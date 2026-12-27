# syntax=docker/dockerfile:1

# Web: build the React app into web/dist. Runs on the build machine; the output is platform independent.
FROM --platform=$BUILDPLATFORM node:26.15.1-alpine@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33 AS web
WORKDIR /src/web
RUN npm install --global pnpm@12.18.0
COPY web/package.json web/pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile
COPY web/ ./
RUN pnpm build

# Go: cross-compile a static binary for the target platform, without emulation.
FROM --platform=$BUILDPLATFORM golang:1.27.5-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS go
WORKDIR /src
COPY go.mod go.sum* ./
RUN go mod download
COPY cmd/ cmd/
COPY --from=web /src/web/dist web/dist
ARG VERSION=dev
ARG TARGETOS TARGETARCH
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -trimpath -ldflags "-s -w -X main.version=${VERSION}" -o /out/pinakes ./cmd/pinakes

# Runtime: only the binary, as a non-root user.
FROM gcr.io/distroless/static-debian13:nonroot@sha256:8ce6dd87e9823c5b48dcfb2c8604714ccb351ce59607327bcc4957448da279b5
LABEL org.opencontainers.image.source="https://github.com/vitor-galache/pinakes" \
      org.opencontainers.image.title="pinakes" \
      org.opencontainers.image.description="A living catalog of everything you've shipped." \
      org.opencontainers.image.licenses="AGPL-3.0-only"
COPY --from=go /out/pinakes /pinakes
# 65532 is the distroless "nonroot" user.
USER 65532:65532
ENTRYPOINT ["/pinakes"]
