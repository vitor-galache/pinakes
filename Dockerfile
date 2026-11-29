# syntax=docker/dockerfile:1

# Web: build the React app into web/dist. Runs on the build machine; the output is platform independent.
FROM --platform=$BUILDPLATFORM node:24.22.3-alpine@sha256:116b800c3754b440ee0aa3ed2f20f5bf3d99a554bfd9adeea09ea8017f6e85f5 AS web
WORKDIR /src/web
RUN npm install --global pnpm@12.18.0
COPY web/package.json web/pnpm-lock.yaml ./
RUN pnpm install --frozen-lockfile
COPY web/ ./
RUN pnpm build

# Go: cross-compile a static binary for the target platform, without emulation.
FROM --platform=$BUILDPLATFORM golang:1.26.11-alpine@sha256:ecb67f987aa1a57794c91d19ade7ae0209f2f0f5496aaef9e6ae85ddf92d02ab AS go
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
      org.opencontainers.image.description="A living catalog of everything you've shipped."
COPY --from=go /out/pinakes /pinakes
# 65532 is the distroless "nonroot" user.
USER 65532:65532
ENTRYPOINT ["/pinakes"]
