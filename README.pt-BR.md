# pinakes

**Um catálogo vivo de tudo que você publicou.**

O Pinakes é um catálogo self-hosted dos seus projetos: o que existe, onde roda, se está no ar agora e quando foi o último deploy. Uma página pública com curadoria mostra o seu trabalho para qualquer pessoa, com o status atual ao lado de cada projeto.

> **Status: início do desenvolvimento.** Ainda não há nada para instalar. O design system e a base técnica (stack, CI, imagem Docker) estão prontos; as funcionalidades do MVP vêm a seguir. Por enquanto o desenvolvimento é individual e pull requests ainda não estão sendo aceitos. Dê watch ou star para acompanhar.

[Read in English](README.md)

## Por quê

Projetos pessoais acabam espalhados entre uma VPS, um PaaS, um free tier qualquer e alguns repositórios no GitHub. Não existe um lugar único para ver o que está no ar, o que quebrou e o que você de fato construiu. O Pinakes é esse lugar, rodando no seu próprio servidor.

## O que vai fazer (MVP)

- **Catálogo:** cadastro de cada projeto com nome, URL pública, repositório, hospedagem, tags de stack e observações.
- **Status ao vivo:** health checks periódicos, exibidos como Operacional, Degradado, Fora do ar ou Sem dados, sempre com rótulo e nunca só por cor.
- **Incidentes:** falhas consecutivas abrem um incidente automaticamente; ele fecha com a duração e uma causa editável.
- **Página pública:** projetos nascem privados. Você escolhe quais aparecem, em que ordem e com qual resumo. Se a verificação falhar, o visitante vê o último status conhecido e a data.
- **Instalação simples:** `docker compose up`, criar a conta de administrador e cadastrar o primeiro projeto.

**Depois do MVP:** alertas por um canal configurável e integração com o GitHub (token só de leitura) para mostrar os eventos de deploy de cada projeto.

## Princípios

- **Self-hosted primeiro.** Seus dados, seu servidor, seu domínio.
- **O dado é o protagonista.** Nome, URL, status e último deploy aparecem sem clique.
- **Status honesto.** Diz o que mediu, com números e horários, e nada que não mediu.
- **Uma página pública que vale compartilhar.** Polida, rápida de carregar, com prévia de link correta e sem rastreamento.

## Roteiro

1. Design: identidade, design system e fluxos *(concluído)*
2. Base técnica: stack, CI e imagem Docker *(concluído)*
3. MVP: catálogo, health checks, incidentes e página pública *(próximo)*
4. Pós-MVP: alertas e integração com o GitHub

## Stack

- **Back-end:** Go (`net/http` da biblioteca padrão), SQLite (`modernc.org/sqlite`), migrações com goose e queries com sqlc.
- **Front-end:** React, TypeScript, Vite, TanStack Router e Query, Radix UI e CSS puro sobre os tokens do [`DESIGN.md`](DESIGN.md).
- **Entrega:** um único binário que serve a API e o app web, empacotado numa imagem Docker multi-arquitetura (`linux/amd64`, `linux/arm64`) em `ghcr.io/vitor-galache/pinakes`, publicada a cada merge na `main`.

Estrutura do repositório, convenções e detalhes do pipeline estão no [`AGENTS.md`](AGENTS.md).

## O nome

O *Pinakes* era o catálogo da Biblioteca de Alexandria, compilado por Calímaco. *Pinax* era a tabuleta onde se registrava algo para ficar.

## Licença

O Pinakes é licenciado sob a [GNU Affero General Public License v3.0](LICENSE) (`AGPL-3.0-only`). Você pode usar, modificar e hospedar livremente. Se rodar uma versão modificada e deixar outras pessoas usarem pela rede, precisa disponibilizar a elas o código modificado sob a mesma licença.
