.PHONY: build build-web build-go dev-web test lint

build: build-web build-go

build-web:
	cd web && pnpm install --frozen-lockfile && pnpm build

build-go:
	CGO_ENABLED=0 go build -trimpath -o bin/pinakes ./cmd/pinakes

dev-web:
	cd web && pnpm dev

test:
	go test ./...
	cd web && pnpm test

lint:
	go vet ./...
	cd web && pnpm lint && pnpm typecheck
