# DESIGN.md — Pinakes

Este arquivo define o design do Pinakes. Toda interface do projeto (painel, página pública, e-mails, favicon) segue estas regras. Se uma decisão nova não couber aqui, atualize este arquivo antes de implementá-la.

> **Versão:** design system v0.1 (nov/2026).
> **Fonte:** design system "Pinakes" no Claude Design (https://claude.ai/artifact/TYQgjDzhQeodNKiGz1JKTq). Quando os dois divergirem, alinhe um com o outro; não deixe a divergência no código.
> **Provisório:** as famílias tipográficas e a fonte do wordmark ainda não foram definidas.

Um catálogo vivo de tudo que você publicou.

*Pinax* era a tabuleta; Pinakes, o catálogo da Biblioteca de Alexandria. O símbolo vem dos pinakes votivos de terracota da Grécia antiga: uma placa vertical com faixa no topo e na base e uma figura em relevo no meio. No lugar da figura, um sol rosa se pondo na base, cortado por sulcos que repetem as faixas da placa: o último deploy do dia. Quase tudo é neutro e silencioso; o rosa aparece só onde há marca ou ação.

---

## 1. Princípios

1. **Silêncio por padrão.** Neutros fazem quase toda a interface. Rosa só em marca, ação principal e foco.
2. **Dado em primeiro plano.** Status, latência, datas e URLs em fonte mono, alinhados e fáceis de comparar.
3. **Tudo na grade de 4.** Espaços, alturas e entrelinhas são múltiplos de 4 px. Sem valores soltos.
4. **Estado honesto.** Status sempre com ícone e texto, nunca só cor. Rosa nunca indica status.
5. **Nunca inventar dado.** Valor ainda desconhecido aparece entre colchetes (`[000] ms`, `[data]`), em mocks, protótipos e estados vazios.

**Proporção de cor numa tela:** 70% fundo (`--bg`/`--surface`), 20% tinta (`--text`), 7% rosa (`--accent`), 3% status.

---

## 2. Regras rápidas (checklist de revisão)

Antes de abrir um PR com UI, confira:

- [ ] Só tokens. Nenhuma cor, espaço, raio ou duração literal no CSS dos componentes.
- [ ] Só tokens semânticos (`--bg`, `--text`, `--accent`…) na interface; a escala (`--pink-*`, `--n-*`) fica para casos documentados aqui.
- [ ] No máximo **um** botão primário (fundo rosa) por tela.
- [ ] Status com ponto/ícone **e** rótulo. Rosa nunca usado para status.
- [ ] Todo espaçamento vem da escala `--space-*`; toda entrelinha é múltiplo de 4.
- [ ] Pesos de fonte só 400, 500 ou 600.
- [ ] Dados (latência, datas, hashes, URLs, versões) em `--font-mono` com números tabulares.
- [ ] Superfícies separadas por borda de 1 px, não por sombra (sombra só em elementos flutuantes).
- [ ] Foco visível em todo controle: anel de 2 px em `--focus`, 2 px de afastamento.
- [ ] Sem degradês, sem animação decorativa, e `prefers-reduced-motion` respeitado.
- [ ] Contraste: 4,5:1 para texto, 3:1 para bordas de controle e ícones, nos **dois** temas.
- [ ] Nenhum dado inventado: o que falta vai entre colchetes.

---

## 3. Marca

### Símbolo

A placa do pinax com um meio sol pousado na base:

- **Placa com cornija e base:** a forma do pinax. O cadastro: cada projeto é uma placa.
- **Sulcos:** dois cortes no sol que repetem as faixas da placa. O relevo.
- **Sol na base:** o pôr do sol sobre a base, o horizonte. Único elemento em rosa.

| Arquivo | Fundo | Placa | Sol |
| --- | --- | --- | --- |
| `logo-light.svg` | Claro (`--bg`, `--surface`) | `--n-900` #1A1720 | `--pink-500` #E94B6E |
| `logo-dark.svg` | Escuro (`--bg` da Noite) | `--n-50` #F4F2F6 | `--pink-600` #C9335A |
| `logo-pink.svg` | Rosa (`--pink-600`) | branco | `--pink-600` (o sol se funde ao fundo) |

Os SVGs estão no grupo **Logos** do design system. Use os arquivos; não redesenhe.

- **Construção** (grade de 32): placa total 19 × 26; cornija e base 19 × 4, raio 1; corpo 16 × 16; sulcos entre partes de 1; sol em meio disco de raio 6 sobre a base do corpo; sulcos do sol 2 × 0,9, em y 19,4 e 21,8.
- **Tamanhos:** uma única versão, legível até 16 px, inclusive no favicon (principal 64; também 48, 32, 24, 20, 16). Abaixo disso, os sulcos podem sumir sem perder o desenho.
- **Respiro mínimo:** 1/4 da largura do símbolo.

### Wordmark e assinatura

- "pinakes", **sempre em minúsculas**, sans 600 com tracking −0,03em (fonte provisória).
- Assinatura horizontal: espaço entre símbolo e nome = 1/4 da altura do símbolo; o nome alinha pelo centro do corpo da placa.
- Há também uma versão vertical para avatares e capas.
- Ainda não há arquivo de assinatura, porque a fonte do wordmark é provisória.

### Não fazer

- Redesenhar como contorno (vira um celular).
- Girar ou inclinar (a placa fica sempre de pé).
- Trocar o rosa do sol, muito menos por cor de status.
- Distorcer a proporção ou aplicar degradê.

---

## 4. Cor

Uma cor de marca, o **rosa poente** (`--pink-50` … `--pink-900`), sobre **neutros levemente frios**, puxados para o violeta da noite (`--n-0` … `--n-950`). Dois temas com os mesmos tokens: **Dia** (claro, padrão) e **Noite** (escuro).

### Regras

- **Na interface, use sempre os tokens semânticos**, não a escala.
- **Um rosa por tela em destaque.** Só a ação principal leva fundo rosa. As demais ações são neutras.
- **`--pink-500` é só da marca.** Sol do símbolo e gráficos. Não passa 4,5:1 com branco (3,7:1), então nunca vira fundo de texto.
- **Texto sobre rosa:** Dia, branco sobre pink-600 (5,1:1); Noite, tinta sobre pink-400 (6,7:1). É o `--on-accent`.
- **Rosa não é status.** Fora do ar usa o vermelho-laranja de falha (`--down`), com ícone, para não confundir com a marca.
- **Sem degradês de fundo.** Cor chapada. O pôr do sol está no símbolo, não em lavagens de cor.
- **Contraste mínimo:** 4,5:1 para texto, 3:1 para bordas de controles e ícones.

### Tokens semânticos

| Token | Dia | Noite | Uso |
| --- | --- | --- | --- |
| `--bg` | `#faf9fb` | `#110f15` | Fundo da página. Cerca de 70% de uma tela. |
| `--surface` | `#ffffff` | `#1a1720` | Cards, tabelas, painéis. |
| `--surface-sunken` | `#f4f2f6` | `#0b0a0e` | Cabeçalho de tabela, áreas de código. |
| `--border` | `#e9e6ee` | `#26222d` | Divisórias e contorno de cards. |
| `--border-strong` | `#d6d2de` | `#3a3543` | Contorno de inputs e botões secundários. ⚠️ ver §11 |
| `--text` | `#1a1720` | `#f4f2f6` | Texto principal. Cerca de 20% de uma tela. |
| `--text-muted` | `#6b6478` | `#a39daf` | Texto de apoio, legendas, metadados. 5,4:1 sobre bg (Dia), 7,3:1 (Noite). |
| `--text-disabled` | `#a39daf` | `#514b5c` | Desabilitado (não precisa de 4,5:1). |
| `--accent` | `#c9335a` | `#f86a88` | Ação principal, links, seleção. 4,9:1 sobre bg (Dia), 6,7:1 (Noite). Nunca indica status. |
| `--accent-hover` | `#a3264a` | `#ff96aa` | Hover e pressionado da ação principal. |
| `--accent-subtle` | `#fff1f3` | `#2b1520` | Fundo de item selecionado (linha de tabela, item de menu). |
| `--on-accent` | `#ffffff` | `#110f15` | Texto e ícone sobre `--accent`. |
| `--focus` | `#e94b6e` | `#f86a88` | Anel de foco de 2 px, com 2 px de afastamento. |
| `--shadow-color` | `rgba(17,15,21,.08)` | `rgba(0,0,0,.4)` | Referência; a sombra pronta é `--shadow-1`. |

### Status

| Estado | Token (Dia / Noite) | Fundo do badge (Dia / Noite) | Quando |
| --- | --- | --- | --- |
| Operacional | `--ok` `#1e7f55` / `#4cc38a` | `--ok-subtle` `#e7f4ee` / `#12261d` | Último check ok dentro do tempo limite |
| Degradado | `--warn` `#a8620a` / `#e5a53a` | `--warn-subtle` `#fbf1e2` / `#2a1f0e` | Respondeu, mas lento ou com falhas isoladas |
| Fora do ar | `--down` `#c83a22` / `#f2735a` | `--down-subtle` `#fbeae6` / `#2c1511` | Falhas consecutivas. Abre incidente |
| Sem dados | `--none` `#6b6478` / `#a39daf` | `--none-subtle` `#f4f2f6` / `#1a1720` | Ainda sem checks ou monitor pausado |

- Sempre com ícone/ponto e texto. Nunca só a cor.
- `--down` também é a cor do botão destrutivo e do erro de campo.
- `--down-border` (`#f2c4ba`) é a borda do botão destrutivo. Só tem valor para o Dia; na Noite herda o mesmo até ser definido.
- `--none` também é a barra de dia sem dados.

### Escala da marca — rosa poente

| Token | Valor | Papel |
| --- | --- | --- |
| `--pink-50` | `#fff1f3` | `--accent-subtle` no Dia |
| `--pink-100` | `#ffe0e6` | |
| `--pink-200` | `#ffc2ce` | |
| `--pink-300` | `#ff96aa` | `--accent-hover` na Noite |
| `--pink-400` | `#f86a88` | `--accent` e `--focus` na Noite |
| `--pink-500` | `#e94b6e` | **Rosa da marca**: sol do símbolo e gráficos. Nunca fundo de texto |
| `--pink-600` | `#c9335a` | `--accent` no Dia; fundo rosa da assinatura |
| `--pink-700` | `#a3264a` | `--accent-hover` no Dia |
| `--pink-800` | `#7a1d3a` | |
| `--pink-900` | `#4f1427` | |

### Escala neutra — frio, puxado para o violeta

| Token | Valor | Papel |
| --- | --- | --- |
| `--n-0` | `#ffffff` | `--surface` no Dia |
| `--n-25` | `#faf9fb` | `--bg` no Dia |
| `--n-50` | `#f4f2f6` | `--surface-sunken` no Dia; placa do símbolo na Noite |
| `--n-100` | `#e9e6ee` | `--border` no Dia |
| `--n-200` | `#d6d2de` | `--border-strong` no Dia |
| `--n-300` | `#bdb7c7` | |
| `--n-400` | `#a39daf` | `--text-muted` na Noite |
| `--n-500` | `#857e92` | |
| `--n-600` | `#6b6478` | `--text-muted` no Dia |
| `--n-700` | `#514b5c` | Texto de descrição em cards, ghost e tags no Dia; `--text-disabled` na Noite |
| `--n-800` | `#3a3543` | `--border-strong` na Noite |
| `--n-850` | `#26222d` | `--border` na Noite |
| `--n-900` | `#1a1720` | `--text` no Dia, `--surface` na Noite; placa do símbolo no Dia |
| `--n-950` | `#110f15` | `--bg` na Noite |

---

## 5. Tipografia

Duas famílias: uma **sans** para a interface (`--font-sans`) e uma **mono** para dados (`--font-mono`). A escala e as regras valem para qualquer família escolhida.

**Famílias a definir:** sans neutra, com números tabulares e boa leitura em 12 px; mono com zero cortado e largura estável. Provisório: fontes do sistema.

```css
--font-sans: ui-sans-serif, system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
--font-mono: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
```

| Estilo | Família | Tamanho / entrelinha · peso | Uso |
| --- | --- | --- | --- |
| `text-3xl` | sans | 48 / 56 · 600, −0,02em | Título da página pública |
| `text-2xl` | sans | 32 / 40 · 600, −0,02em | Título de página no painel |
| `text-xl` | sans | 24 / 32 · 600, −0,01em | Título de seção |
| `text-lg` | sans | 20 / 28 · 600 | Nome do projeto no card |
| `text-md` | sans | 16 / 24 · 400 | Corpo de texto, descrições |
| `text-sm` | sans | 14 / 20 · 400 | Texto de apoio, tabelas, formulários (tamanho base do `body`) |
| `text-xs` | sans | 12 / 16 · 500 | Legendas e metadados |
| `label` | sans | 12 / 16 · 600, +0,06em, caixa alta | Rótulo de seção e cabeçalho de tabela |
| `mono-md` | mono | 14 / 20 · 400 | Dados em destaque |
| `mono-sm` | mono | 12 / 16 · 400 | URLs, hashes, timestamps |

- **Três pesos:** 400 para texto, 500 para rótulos, 600 para títulos. Nada de 700+.
- **Entrelinha na grade:** toda entrelinha é múltiplo de 4. Títulos grandes com tracking de −0,02em.
- **Mono para dado:** latência, datas, hashes, URLs e versões. Números tabulares (`font-variant-numeric: tabular-nums`) nas tabelas.
- **Medida de leitura:** parágrafos com 60 a 72 caracteres por linha.

### Voz e texto

- Frases curtas, em minúsculas comuns (sentence case). Caixa alta só no estilo `label`.
- Botões com verbo no infinitivo: "Verificar agora", "Excluir", "Salvar".
- Datas relativas curtas nos metadados ("há 1 min"), em mono.
- O nome do produto é sempre "pinakes" em minúsculas no wordmark.

---

## 6. Espaçamento e layout

Base de 4 px. Espaço é o principal recurso de hierarquia: quanto mais distantes, menos relacionados. Use só valores da escala.

| Token | Valor | Uso típico |
| --- | --- | --- |
| `--space-0` | 0 | Sem espaço |
| `--space-px` | 2px | Ponto de status até o texto colado |
| `--space-1` | 4px | Ícone e rótulo; itens de uma tag |
| `--space-2` | 8px | Padding de badge; entre tags |
| `--space-3` | 12px | Padding vertical de botões e linhas |
| `--space-4` | 16px | Padding de inputs; padding de card compacto |
| `--space-5` | 24px | Padding de card; gutter da grade |
| `--space-6` | 32px | Entre grupos dentro de uma seção |
| `--space-7` | 48px | Entre seções no painel |
| `--space-8` | 64px | Margem lateral no desktop |
| `--space-9` | 96px | Entre seções da página pública |
| `--space-10` | 128px | Respiro do topo da página pública |

| Ritmo | Valores | Exemplo |
| --- | --- | --- |
| Dentro do componente | 4 · 8 · 12 | Ícone e texto, padding interno |
| Itens relacionados | 8 · 12 · 16 | Rótulo e campo, título e descrição |
| Entre grupos | 24 · 32 | Cards de uma lista, blocos de um formulário |
| Entre seções | 48 · 64 · 96 | 48 a 64 no painel, 96 na página pública |

### Grade e containers

| Faixa | Largura | Colunas | Margem | Gutter | Cards de projeto |
| --- | --- | --- | --- | --- | --- |
| sm | < 640 | 4 | 16 | 16 | 1 por linha |
| md | 640 – 959 | 8 | 32 | 24 | 2 por linha |
| lg | ≥ 960 | 12 | 64 | 24 | 3 por linha (4 col cada) |

| Token | Valor | Uso |
| --- | --- | --- |
| `--container-public` | 1120px | Container centralizado da página pública |
| `--container-panel` | 1440px | Largura máxima do painel (fluido até aqui) |
| `--sidebar-width` | 240px | Menu lateral do painel; vira barra superior abaixo de 960 px |
| `--grid-columns` | 12 | Colunas em lg (8 em md, 4 em sm) |
| `--grid-gutter` | 24px | Gutter em md e lg (16 em sm) |
| `--bp-sm` | 640px | Início da faixa md |
| `--bp-md` | 960px | Início da faixa lg |
| `--bp-lg` | 1280px | Breakpoint largo |

### Alturas de controle

| Token | Valor | Uso |
| --- | --- | --- |
| `--control-sm` | 32px | Só em tabelas densas do painel |
| `--control-md` | 40px | **Padrão** de botões e inputs |
| `--control-lg` | 48px | Controles grandes; altura da linha de tabela |
| `--touch-min` | 44px | Área clicável mínima em telas de toque |

---

## 7. Forma, borda e elevação

| Token | Valor | Uso |
| --- | --- | --- |
| `--radius-sm` | 4px | Tags e badges internos |
| `--radius-md` | 8px | Botões e inputs |
| `--radius-lg` | 12px | Cards e painéis |
| `--radius-full` | 999px | Pontos de status e pílulas |
| `--border-width` | 1px | Toda borda |
| `--focus-width` | 2px | Anel de foco |
| `--focus-offset` | 2px | Afastamento do anel de foco |
| `--shadow-1` | Dia: `0 4px 16px rgba(17,15,21,.08), 0 1px 2px rgba(17,15,21,.06)` · Noite: `0 4px 16px rgba(0,0,0,.4)` | Nível 1: menus, popovers e diálogos |

- **Raio aninhado:** elemento dentro de outro tem raio interno = externo − padding.
- **Borda sempre de 1 px.**
- **Elevação:** superfícies se separam por borda, não por sombra. `--shadow-1` só no nível 1, para o que flutua sobre o conteúdo.
- **Foco:** visível em todo controle; anel de 2 px em `--focus` com 2 px de afastamento. Nunca remover o outline sem substituir.

---

## 8. Ícones e movimento

**Ícones.** Ícones de linha, traço de 1,5 px, pontas arredondadas, na cor do texto ao lado (`currentColor`). Tamanhos: 16 em texto pequeno, 20 em botões, 24 em navegação. Ícone decorativo leva `aria-hidden="true"`.

**Movimento.** Movimento só informa mudança de estado. Sem animação decorativa.

| Token | Valor | Uso |
| --- | --- | --- |
| `--dur-fast` | 120ms | Hover, cor, foco |
| `--dur-base` | 200ms | Menus, painéis, toasts |
| curva | `cubic-bezier(.2, 0, 0, 1)` | Todas as transições |

Com `prefers-reduced-motion: reduce`, tudo é instantâneo (0 ms). Na prática: declare as transições só dentro de `@media (prefers-reduced-motion: no-preference)`.

---

## 9. Componentes

O mínimo para montar o painel e a página pública, todos só com os tokens. Classes com prefixo `pk-`, nomes em inglês, BEM (`block__element--modifier`). Não há JavaScript de componente.

| Componente | Classe | Resumo |
| --- | --- | --- |
| Button | `.pk-btn` + `--primary`/`--secondary`/`--ghost`/`--destructive` | Primário: um por tela. Destrutivo nunca preenchido |
| TextField | `.pk-field` | Rótulo, entrada de 40 px, ajuda ou erro com ícone |
| StatusBadge | `.pk-badge` + `--ok`/`--warn`/`--down`/`--none` | Pílula com ponto e rótulo, sempre os dois |
| StackTag | `.pk-tag` | Mono, neutra, raio sm. Tags nunca levam cor |
| UptimeBar | `.pk-uptime` | Uma barra por dia, cor do pior status do dia |
| ProjectCard | `.pk-card` | Nome, URL, status, descrição, tags e três métricas |
| ProjectTable | `.pk-table` | Linha de 48 px do painel, números à direita em mono |

Utilitários: `.pk-mono` (mono + números tabulares), `.pk-label` (estilo `label` em `--text-muted`), `.pk-icon` (16 × 16).

### Button

Dispara uma ação; o primário leva o único fundo rosa da tela.

| Variante | Classe | Aparência |
| --- | --- | --- |
| Primário | `.pk-btn--primary` | Fundo `--accent`, texto `--on-accent`, hover `--accent-hover`. **Um por tela** |
| Secundário | `.pk-btn--secondary` | Borda `--border-strong` sobre `--surface`; hover `--surface-sunken` |
| Ghost | `.pk-btn--ghost` | Sem borda nem fundo, texto `--n-700` (Noite: `--text-muted`); hover `--surface-sunken` |
| Destrutivo | `.pk-btn--destructive` | **Nunca preenchido:** texto `--down`, borda `--down-border`, fundo `--surface`; hover `--down-subtle`. Pede confirmação |

- Altura `--control-md` (40), padding horizontal 16 (ghost 12), raio `--radius-md`, texto 14/20 · 500. Ícone de 16 px com 8 px de gap.
- Estados: padrão, hover, foco (anel) e desabilitado (fundo `--border`, texto `--text-disabled`, `cursor: not-allowed`).
- Quem consome fornece o rótulo e, no destrutivo, a confirmação.

```html
<button type="button" class="pk-btn pk-btn--primary"><svg class="pk-icon" aria-hidden="true">…</svg>Novo projeto</button>
<button type="button" class="pk-btn pk-btn--secondary">Verificar agora</button>
```

### TextField

Recebe um valor de texto, com rótulo acima e ajuda ou erro abaixo.

- Rótulo 14/20 · 500 em `--text`; entrada `--control-md` (40), padding horizontal 12, borda `--border-strong`, raio `--radius-md`, fundo `--surface`; ajuda 12/16 em `--text-muted`; 8 px entre as partes.
- Dados (URL, repositório, token) com `.pk-mono` na entrada.
- Erro: `.pk-field--error` no wrapper e `aria-invalid="true"` na entrada; borda e mensagem em `--down`, com ícone de alerta de 14 px antes do texto.
- Ajuda e erro ligados à entrada por `aria-describedby`.

```html
<div class="pk-field">
  <label class="pk-field__label" for="url">URL pública</label>
  <input class="pk-field__input pk-mono" id="url" type="url" aria-describedby="url-help">
  <div class="pk-field__help" id="url-help">Endereço que o health check vai chamar.</div>
</div>
```

### StatusBadge

Mostra o estado de um projeto como pílula com ponto e rótulo; sempre os dois, nunca só a cor.

- Altura 24, padding horizontal 8, `--radius-full`, rótulo 12/16 · 600; ponto de 8 px (`::before`, `currentColor`), 6 px antes do texto.
- Cores conforme a tabela de Status (§4). Rosa nunca indica status.

```html
<span class="pk-badge pk-badge--ok">Operacional</span>
```

### StackTag

Nomeia uma tecnologia do projeto em mono, neutra; tags nunca levam cor.

- Altura 24, padding horizontal 8, borda `--border`, fundo `--surface-sunken`, raio `--radius-sm`, mono 12, texto `--n-700` (Noite: `--text-muted`). 8 px entre tags.

```html
<div class="pk-tags"><span class="pk-tag">.NET</span><span class="pk-tag">PostgreSQL</span></div>
```

### UptimeBar

Resume os últimos 30 dias de um projeto com uma barra por dia, na cor do pior status do dia.

- Topo: `label` "Últimos 30 dias" à esquerda, percentual em mono 12 à direita. 12 px entre blocos.
- Barras de 32 px de altura, 3 px de intervalo, raio 2: `--ok`, `--warn`, `--down`; sem dados em `--border-strong`.
- Eixo: "30 dias atrás" / "hoje" em mono 11, `--text-muted`.
- Quem consome fornece o `aria-label` (no contêiner com `role="img"`) com o resumo em palavras e o percentual.
- Na página pública pode ser omitida e mostrar só o último check.

```html
<div class="pk-uptime">
  <div class="pk-uptime__header"><span class="pk-label">Últimos 30 dias</span><span class="pk-uptime__value">[DISPONIBILIDADE %]</span></div>
  <div class="pk-uptime__bars" role="img" aria-label="…">
    <div class="pk-uptime__day"></div>
    <div class="pk-uptime__day pk-uptime__day--warn"></div>
    <div class="pk-uptime__day pk-uptime__day--down"></div>
    <div class="pk-uptime__day pk-uptime__day--none"></div>
  </div>
  <div class="pk-uptime__axis"><span>30 dias atrás</span><span>hoje</span></div>
</div>
```

### ProjectCard

Apresenta um projeto na página pública e na grade: nome, URL, status, descrição, stack e três métricas.

- Padding 24, borda `--border`, raio `--radius-lg`, fundo `--surface`, 16 px entre blocos; **sem sombra**.
- Topo: nome em `text-lg` (20/28 · 600) e URL em mono 12 na cor `--accent` (hover `--accent-hover`) com "↗"; StatusBadge à direita.
- Descrição 14/20 em `--n-700` (Noite: `--text-muted`).
- Métricas em grade de 3 colunas, separadas por borda `--border` no topo: rótulo 12 em `--text-muted`, valor em mono 14 tabular. Padrão: Latência · Último deploy · Hospedagem.
- Grade: 1 por linha em sm, 2 em md, 3 em lg.
- Valor ainda desconhecido vai entre colchetes (`[000] ms`, `[data]`), nunca inventado.

```html
<article class="pk-card">
  <div class="pk-card__header">
    <div class="pk-card__title"><h3 class="pk-card__name">cupnote</h3><a class="pk-card__url" href="…">[url] ↗</a></div>
    <span class="pk-badge pk-badge--ok">Operacional</span>
  </div>
  <p class="pk-card__desc">PWA para registrar extrações de café.</p>
  <div class="pk-tags"><span class="pk-tag">PWA</span></div>
  <dl class="pk-card__metrics">
    <div class="pk-card__metric"><dt>Latência</dt><dd>[000] ms</dd></div>
    <div class="pk-card__metric"><dt>Último deploy</dt><dd>[data]</dd></div>
    <div class="pk-card__metric"><dt>Hospedagem</dt><dd>[VPS]</dd></div>
  </dl>
</article>
```

### ProjectTable

Lista os projetos no painel, uma linha por projeto, com números alinhados à direita em mono.

- Contêiner: borda `--border`, raio `--radius-lg`, fundo `--surface`.
- Colunas: projeto (nome 14 · 500 + URL mono 12 em `--text-muted`, com reticências), status (StatusBadge), latência (mono 13, à direita, tabular), último check (mono 13, `--text-muted`), ação de 32 px (`--control-sm`, botão com `aria-label`).
- Cabeçalho de 36 px em `--surface-sunken`, estilo `label`. Linhas de 48 px (`--control-lg`), ou 40 com `.pk-table--compact`; borda `--border` entre linhas; padding horizontal 16, 16 px entre colunas.
- Linha selecionada (`aria-selected="true"`) usa `--accent-subtle`; **nada de zebra**.
- No painel a tabela também tem a coluna VISIBILIDADE (Público/Privado): projetos novos entram como privados.

```html
<div class="pk-table" role="table" aria-label="Projetos">
  <div class="pk-table__head" role="row">…Projeto · Status · Latência · Último check…</div>
  <div class="pk-table__row" role="row" aria-selected="true">…</div>
</div>
```

---

## 10. Tokens em CSS

Implementação de referência. O tema Dia é o padrão; a Noite entra com `data-theme="dark"` no `<html>`.

```css
:root {
  /* Scale — sunset pink */
  --pink-50: #fff1f3;  --pink-100: #ffe0e6; --pink-200: #ffc2ce; --pink-300: #ff96aa;
  --pink-400: #f86a88; --pink-500: #e94b6e; --pink-600: #c9335a; --pink-700: #a3264a;
  --pink-800: #7a1d3a; --pink-900: #4f1427;

  /* Scale — cool neutrals */
  --n-0: #ffffff;   --n-25: #faf9fb;  --n-50: #f4f2f6;  --n-100: #e9e6ee;
  --n-200: #d6d2de; --n-300: #bdb7c7; --n-400: #a39daf; --n-500: #857e92;
  --n-600: #6b6478; --n-700: #514b5c; --n-800: #3a3543; --n-850: #26222d;
  --n-900: #1a1720; --n-950: #110f15;

  /* Semantic — light theme */
  --bg: #faf9fb;
  --surface: #ffffff;
  --surface-sunken: #f4f2f6;
  --border: #e9e6ee;
  --border-strong: #d6d2de;
  --text: #1a1720;
  --text-muted: #6b6478;
  --text-disabled: #a39daf;
  --accent: #c9335a;
  --accent-hover: #a3264a;
  --accent-subtle: #fff1f3;
  --on-accent: #ffffff;
  --focus: #e94b6e;

  --ok: #1e7f55;   --ok-subtle: #e7f4ee;
  --warn: #a8620a; --warn-subtle: #fbf1e2;
  --down: #c83a22; --down-subtle: #fbeae6; --down-border: #f2c4ba;
  --none: #6b6478; --none-subtle: #f4f2f6;

  --shadow-color: rgba(17, 15, 21, 0.08);
  --shadow-1: 0 4px 16px rgba(17, 15, 21, 0.08), 0 1px 2px rgba(17, 15, 21, 0.06);

  /* Typography */
  --font-sans: ui-sans-serif, system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
  --font-mono: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;

  /* Spacing */
  --space-0: 0;    --space-px: 2px; --space-1: 4px;  --space-2: 8px;
  --space-3: 12px; --space-4: 16px; --space-5: 24px; --space-6: 32px;
  --space-7: 48px; --space-8: 64px; --space-9: 96px; --space-10: 128px;

  /* Shape */
  --radius-sm: 4px; --radius-md: 8px; --radius-lg: 12px; --radius-full: 999px;
  --border-width: 1px; --focus-width: 2px; --focus-offset: 2px;

  /* Controls */
  --control-sm: 32px; --control-md: 40px; --control-lg: 48px; --touch-min: 44px;

  /* Layout */
  --container-public: 1120px; --container-panel: 1440px; --sidebar-width: 240px;
  --grid-columns: 12; --grid-gutter: 24px;
  /* Breakpoints (use the literal values in @media): sm 640px · md 960px · lg 1280px */

  /* Motion */
  --dur-fast: 120ms; --dur-base: 200ms;
  --ease: cubic-bezier(.2, 0, 0, 1);
}

[data-theme="dark"] {
  --bg: #110f15;
  --surface: #1a1720;
  --surface-sunken: #0b0a0e;
  --border: #26222d;
  --border-strong: #3a3543;
  --text: #f4f2f6;
  --text-muted: #a39daf;
  --text-disabled: #514b5c;
  --accent: #f86a88;
  --accent-hover: #ff96aa;
  --accent-subtle: #2b1520;
  --on-accent: #110f15;
  --focus: #f86a88;

  --ok: #4cc38a;   --ok-subtle: #12261d;
  --warn: #e5a53a; --warn-subtle: #2a1f0e;
  --down: #f2735a; --down-subtle: #2c1511; /* --down-border inherits the light theme value */
  --none: #a39daf; --none-subtle: #1a1720;

  --shadow-color: rgba(0, 0, 0, 0.4);
  --shadow-1: 0 4px 16px rgba(0, 0, 0, 0.4);
}

body {
  margin: 0;
  background: var(--bg);
  color: var(--text);
  font-family: var(--font-sans);
  font-size: 14px;
  line-height: 20px;
  -webkit-font-smoothing: antialiased;
}
```

---

## 11. Pendências

Decisões em aberto. Não as "resolva" no código por conta própria: decida, atualize o design system e este arquivo, e só então implemente.

- **Famílias tipográficas** (sans e mono) e **fonte do wordmark** ainda provisórias; por isso não há arquivo de assinatura.
- **Contraste dos badges no Dia:** o rótulo de 12 px sobre o fundo do próprio badge fica um pouco abaixo de 4,5:1 (Operacional 4,4, Degradado 4,25, Fora do ar 4,4).
- **`--border-strong`** dá 1,5:1 sobre `--surface` nos dois temas, abaixo dos 3:1 pedidos para bordas de controle (afeta inputs e botão secundário).
- **`--down-border` na Noite** não tem valor próprio; herda o do Dia.
- **Escolha do tema:** os tokens definem Dia e Noite, mas ainda não está definido se o tema segue `prefers-color-scheme`, uma escolha do usuário, ou os dois.
