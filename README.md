# pinakes

**A living catalog of everything you've shipped.**

Pinakes is a self-hosted catalog for your projects: what exists, where it runs, whether it's up right now, and when it was last deployed. A curated public page lets you show your work to anyone, with the current status next to each project.

> **Status: early development.** Nothing to install yet. The design system and the technical foundation (stack, CI, Docker image) are in place; the MVP features come next. Development is solo for now, so pull requests are not being accepted yet. Feel free to watch or star the repo to follow along.

[Leia em português](README.pt-BR.md)

## Why

Side projects end up scattered across a VPS, a PaaS, a free tier somewhere and a few GitHub repos. There is no single place to see what's live, what broke, and what you've actually built. Pinakes is that place, and it runs on your own server.

## What it will do (MVP)

- **Catalog:** register each project with name, public URL, repository, hosting, stack tags and notes.
- **Live status:** periodic health checks, shown as Operational, Degraded, Down or No data, always with a label and never by color alone.
- **Incidents:** consecutive failures open an incident automatically; it closes with its duration and an editable cause.
- **Public page:** projects are private by default. You choose which ones appear, in what order and with which summary. If a check fails, visitors see the last known status and its date.
- **Easy install:** `docker compose up`, create the admin account, add your first project.

**After the MVP:** alerts through a configurable channel, and GitHub integration (read-only token) to show deploy events per project.

## Principles

- **Self-hosted first.** Your data, your server, your domain.
- **The data is the hero.** Name, URL, status and last deploy are visible without a click.
- **Honest status.** It says what it measured, with numbers and timestamps, and nothing it didn't.
- **A public page worth sharing.** Polished, fast to load, with proper link previews and no tracking.

## Roadmap

1. Design: identity, design system, flows *(done)*
2. Technical foundation: stack, CI, Docker image *(done)*
3. MVP: catalog, health checks, incidents, public page *(next)*
4. Post-MVP: alerts, GitHub integration

## Stack

- **Back-end:** Go (standard library `net/http`), SQLite (`modernc.org/sqlite`), migrations with goose, queries with sqlc.
- **Front-end:** React, TypeScript, Vite, TanStack Router and Query, Radix UI, and plain CSS built on the tokens in [`DESIGN.md`](DESIGN.md).
- **Delivery:** a single binary that serves both the API and the web app, shipped as a multi-arch Docker image (`linux/amd64`, `linux/arm64`) at `ghcr.io/vitor-galache/pinakes` and published on every merge to `main`.

Repository layout, conventions and pipeline details are in [`AGENTS.md`](AGENTS.md).

## The name

The *Pinakes* was the catalog of the Library of Alexandria, compiled by Callimachus. A *pinax* was the tablet on which something was recorded to last.

## License

Pinakes is licensed under the [GNU Affero General Public License v3.0](LICENSE) (`AGPL-3.0-only`). You can use, modify and self-host it freely. If you run a modified version and let others use it over a network, you must make your modified source code available to them under the same license.
