# AGENTS.md — Pinakes

Guia para desenvolver no Pinakes: stack, estrutura do repositório, imagem Docker e pipeline. Para tudo que é visual (cores, tipografia, espaçamento, componentes), siga o [`DESIGN.md`](DESIGN.md).

O Pinakes é um catálogo self-hosted de projetos: o que existe, onde roda, se está no ar e quando foi o último deploy, com uma página pública para compartilhar. É entregue como uma única imagem Docker, instalada com `docker compose up`.

## Idioma

Tudo que é código ou histórico do repositório é escrito em **inglês**:

- Mensagens de commit, nomes de branch, títulos e descrições de PR.
- Identificadores (pacotes, tipos, funções, variáveis, rotas, colunas e tabelas do banco, variáveis de ambiente).
- Comentários, mensagens de log e de erro, nomes de arquivo e testes.

Textos de interface exibidos ao usuário ficam fora dessa regra.

## Stack

| Camada | Ferramenta |
| --- | --- |
| Back-end | Go (última versão estável), `net/http` da biblioteca padrão com os padrões de rota do Go 1.22+, sem framework |
| Banco | SQLite via `modernc.org/sqlite` (Go puro, sem CGO) |
| Migrações | `goose`, arquivos SQL em `migrations/`, aplicadas no boot |
| Queries | `sqlc`, código Go tipado gerado a partir de SQL |
| Front-end | React 19 + TypeScript + Vite |
| Rotas / dados | TanStack Router / TanStack Query |
| Componentes | Radix UI (primitivos acessíveis), estilizados com o CSS do `DESIGN.md` |
| Estilo | CSS puro: `tokens.css` + classes `pk-` em BEM. Sem Tailwind |
| Lint / format | `golangci-lint` (Go), Biome (web) |
| Testes | `go test` (Go), Vitest + Testing Library (web) |
| Gerenciador JS | pnpm, Node LTS |
| Imagem | multi-stage, final em `gcr.io/distroless/static:nonroot` |
| CI/CD | GitHub Actions, imagem em `ghcr.io/vitor-galache/pinakes` |

## Estrutura do repositório

Segue o layout usual da comunidade Go: binários em `cmd/`, código da aplicação em `internal/` (não importável de fora), e o front-end em `web/`.

```
cmd/pinakes/            main.go: subcomandos `serve` (padrão) e `healthcheck`
internal/
  config/               leitura das variáveis PINAKES_*
  server/               roteamento HTTP, middlewares, entrega do SPA e das meta tags
  store/                acesso ao banco: único pacote que conhece SQL e o driver
  <domínio>/            um pacote por domínio (ex.: projects, checks, incidents)
migrations/             migrações goose em SQL
sqlc.yaml
web/                    app React (Vite)
  src/
    styles/tokens.css   tokens do DESIGN.md §10, copiados como estão
  embed.go              //go:embed dist: o build do Vite entra no binário
Dockerfile
compose.yaml
.env.example
Makefile                dev, build, test, lint, generate
.github/
  workflows/ci.yml
  workflows/release.yml
  dependabot.yml        gomod, npm, github-actions, docker
```

Pacotes de `internal/` são organizados por domínio, não por camada técnica. Evite pacotes genéricos como `utils` ou `helpers`.

## Back-end

- Um único binário serve a API, o app React e os arquivos estáticos.
- Rotas:
  - `/api/*`: API JSON.
  - `/api/health`: 200 quando o servidor está de pé e o banco responde.
  - `/`: página pública (rota do app React).
  - `/admin`: painel (rota do app React).
  - Qualquer outro caminho: arquivo de `web/dist` se existir; senão, `index.html`.
- Arquivos com hash no nome (`/assets/*`) saem com cache longo e imutável; `index.html` sem cache.
- Configuração só por variáveis de ambiente com prefixo `PINAKES_` (ex.: `PINAKES_ADDR=:8080`, `PINAKES_DATA_DIR=/data`). Toda variável nova entra no `.env.example`.

## Front-end

- Painel e página pública são o mesmo app React e seguem o mesmo `DESIGN.md`.
- Só tokens semânticos nos componentes; nada de cor, espaço, raio ou duração literal.
- A página pública é compartilhada por link, então:
  - **Meta tags de prévia:** crawlers de prévia (WhatsApp, LinkedIn, Slack) não executam JS. O Go reescreve o `<head>` do `index.html` a cada requisição com `og:title`, `og:description`, `og:image`, `og:url` e `twitter:card` da página pedida.
  - **Primeira pintura:** o `index.html` já traz o esqueleto da página em CSS puro (fundo, tema, placeholders), para não ficar em branco enquanto o JS carrega.
- Em desenvolvimento, o Vite faz proxy de `/api` para o servidor Go.

## Banco

O banco é SQLite hoje e deve continuar fácil de migrar para Postgres:

- Todo SQL fica em `migrations/` e nas queries do `sqlc`. Só `internal/store` conhece o driver.
- Use só o subconjunto comum de SQL: tipos `TEXT`, `INTEGER`, `REAL`. Sem `AUTOINCREMENT`, `JSON1`, `ATTACH` ou `PRAGMA` dentro das queries.
- Chaves primárias geradas pela aplicação: UUIDv7 em `TEXT`.
- Datas em UTC, texto RFC 3339.
- A conexão abre em modo WAL com `busy_timeout`, configurados no `store`.
- Código gerado pelo `sqlc` é versionado; rode `make generate` depois de mudar SQL.

## Imagem Docker

`Dockerfile` multi-stage:

1. `node`: `pnpm install --frozen-lockfile && pnpm build` em `web/`.
2. `golang`: copia `web/dist` e roda `CGO_ENABLED=0 go build -trimpath -ldflags "-s -w -X main.version=…"`.
3. `gcr.io/distroless/static:nonroot`: só o binário.
   - `EXPOSE 8080`, `VOLUME /data`.
   - `HEALTHCHECK CMD ["/pinakes", "healthcheck"]`: distroless não tem shell nem curl, então o próprio binário chama `/api/health`.
   - Labels OCI (`org.opencontainers.image.source`, `revision`, `created`).

## Compose

`compose.yaml` com um serviço:

- `image: ${PINAKES_IMAGE:-ghcr.io/vitor-galache/pinakes:main}`
- Volume nomeado `pinakes-data:/data` (o arquivo SQLite fica aqui).
- Porta `${BIND_ADDRESS:-127.0.0.1}:${HOST_PORT:-8080}:8080`. Loopback por padrão, porque o Docker publica portas por cima do firewall do host.
- `env_file: .env` (opcional), `restart: unless-stopped`, `read_only: true`, `cap_drop: [ALL]`, `security_opt: [no-new-privileges:true]`.

Atualizar uma instalação: `docker compose pull && docker compose up -d`. As migrações rodam no boot.

## Pipeline

**`ci.yml`**, em todo PR e push para a `main`:

- Go: `go mod tidy` sem diff, `sqlc generate` sem diff, `golangci-lint`, `go test -race ./...`.
- Web: `pnpm install --frozen-lockfile`, `biome check`, `tsc --noEmit`, `vitest run`, `pnpm build`.
- Docker: build da imagem sem publicar (amd64, com cache do GitHub Actions).

**`release.yml`**, em push para a `main` (merge de PR):

- Build multi-arquitetura (`linux/amd64`, `linux/arm64`) com Buildx e QEMU.
- Publica no GHCR com `GITHUB_TOKEN` (`permissions: packages: write`).
- Tags: `main` e `sha-<7 caracteres>`. `latest` fica reservado para versões semânticas (tags `v*`).

Nenhum workflow guarda segredos de servidor ou faz deploy: quem hospeda atualiza pelo compose.

**Versões alinhadas.** O CI e a imagem usam as mesmas versões de Go e Node. Ao mudar uma delas (inclusive num PR do Dependabot, que só atualiza o `Dockerfile`), atualize os três lugares no mesmo PR:

- Go: imagem `golang` no `Dockerfile` e a linha `toolchain` do `go.mod` (o CI lê dela). A linha `go` é a versão mínima e só sobe quando o código precisar.
- Node: imagem `node` no `Dockerfile` e `node-version` no `ci.yml`.
