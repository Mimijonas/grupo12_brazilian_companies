# grupo12_brazilian_companies

Trabalho final de **CE302 — Elementos de Programação para Estatística** (UFPR,
2026.2). Análise da base **Brazilian Companies** do TidyTuesday (`2026-01-27`):
141.332 empresas brasileiras com capital social declarado acima de R$ 150 mil,
a partir do Cadastro Nacional da Pessoa Jurídica (Receita Federal).

## Integrantes

- Ana Sofia
- Breno Dias
- Camila Ogawa
- Henrique Kotelok
- Maria Oliveira

## Entregas

| Item | Link |
|---|---|
| Aplicativo Shiny | https://brenodias.shinyapps.io/brazilian-companies/ |
| Vídeo de apresentação | https://youtu.be/1lvWn55EkIo?si=7Im_gzZDxL-QJgTf |
| Relatório | [`relatorio/relatorio.Rmd`](relatorio/relatorio.Rmd) — **pronto**: 30 páginas A4 em [`relatorio.pdf`](relatorio/relatorio.pdf) |

## Como rodar

Precisa de R com `shiny`, `ggplot2` e `DT`:

```r
install.packages(c("shiny", "ggplot2", "DT"))
```

Os dados tratados (`dados/tratados/companies.rds`) já estão no repositório, então
o app roda direto:

```r
shiny::runApp()
```

Para refazer o tratamento a partir dos CSV originais (eles **não** estão
versionados — são 20 MB que o script baixa de novo em segundos):

```r
source("scripts/00_baixar.R")    # baixa os 4 CSV para dados/brutos/
source("scripts/01_importar.R")  # confere, trata e grava dados/tratados/
source("scripts/02_perfil.R")    # diagnóstico em saidas/tabelas/perfil.txt
```

## Organização

```
app.R                      junta as 10 abas e sobe o app
R/comum.R                  o que todas as abas compartilham (cores, formatação)
R/abaNN_assunto.R          uma aba por arquivo
scripts/                   baixar, tratar e perfilar os dados
dados/tratados/            companies.rds (versionado: o app precisa dele)
dados/brutos/              CSV originais (fora do repositório)
relatorio/relatorio.Rmd    o relatório
relatorio/impressao.css    folha de estilo A4 (corpo 12pt, entrelinha 1,5)
relatorio/abnt.csl         estilo de citacao ABNT (NBR 6023 / 10520)
relatorio/render.R         renderiza o .Rmd e imprime o PDF
```

## Relatório

```bash
cd relatorio && Rscript render.R
```

O `render.R` compila o `.Rmd` e, em seguida, imprime o HTML em PDF A4 usando o
Chrome em modo headless. O caminho usual seria `bookdown::pdf_document2`, que
exige uma distribuição LaTeX instalada; o Chrome já está na máquina e respeita
a folha de estilo `impressao.css`, onde ficam as margens, o corpo de 12pt e a
entrelinha de 1,5. O número de páginas do PDF é, portanto, o número de páginas
que se vê no papel: **30**.

As citações e as referências seguem a **ABNT**, pelo estilo CSL oficial
(`abnt.csl`). Uma linha dele foi alterada e o motivo está comentado no próprio
arquivo: o estilo publicado traz a citação entre parênteses com só a primeira
letra maiúscula, e a NBR 10520 pede a fonte em maiúsculas nesse caso.

Nenhum valor numérico do texto foi digitado. Todos saem de código embutido
(`` `r ...` ``) sobre `dados/tratados/companies.rds`, de modo que mudar o
pré-processamento muda o texto na próxima renderização.

**Cada aba vive em seu próprio arquivo.** É o que permite cinco pessoas
trabalharem ao mesmo tempo: dois PRs que mexem no mesmo `app.R` brigam linha a
linha, dois PRs em arquivos diferentes não se encostam. Para somar uma aba:

1. crie `R/abaNN_seu_assunto.R` com `abaNNUI(id, dados)` e `abaNNServer(id, dados)`
   — use `R/aba02_distribuicao.R` como molde;
2. acrescente **uma linha** na lista `ABAS`, em `app.R`.

## Abas

| # | Aba | Responsável | Estado |
|---|---|---|---|
| 1 | Panorama geral | Breno | **pronta** |
| 2 | Distribuição do capital social | Ana | **pronta** |
| 3 | Porte da empresa | Henrique | **pronta** |
| 4 | Natureza jurídica | Henrique | **pronta** |
| 5 | Qualificação do responsável | Maria | **pronta** |
| 6 | Cruzamento de duas categorias | Maria | **pronta** |
| 7 | Cauda superior (top 1%) | Ana | **pronta** |
| 8 | Concentração (Lorenz / Gini) | Camila | **pronta** |
| 9 | Qualidade do dado | Camila | **pronta** |
| 10 | Busca de empresas | Breno | **pronta** |

A divisão acima é uma **proposta** — vale o que o grupo combinar. O que ela leva
em conta é o que a base sustenta: são 6 colunas, com **uma única variável
quantitativa** (`capital_stock`) e três categóricas. Não há data, UF nem CNAE,
então aba de "tendência no tempo", mapa ou corte por setor **não é possível**
com estes dados.

## Declaração de uso de IA

Conforme exigido no enunciado: o uso de inteligência artificial deve ser
declarado em todas as partes do projeto. Cada integrante registra aqui o que
usou e em quê.

- **Breno** — Claude (Anthropic) no apoio à estruturação do código de
  importação e tratamento (`scripts/`), na construção dos módulos do
  aplicativo (`R/aba*.R`) e na revisão da redação do relatório. As decisões
  analíticas, a escolha das técnicas estatísticas e a interpretação dos
  resultados são de responsabilidade dos autores. Todos os valores numéricos
  foram conferidos contra `saidas/tabelas/perfil.txt`, gerado pelos próprios
  scripts, de forma independente do texto.
- **Camila** — Claude (Anthropic) na revisão do relatório (conferência dos
  números contra os dados e correção de inconsistências no texto), na
  elaboração do roteiro do vídeo e na organização das entregas.
- **Henrique** — Claude (Anthropic) no apoio ao desenvolvimento das abas
  3 (Porte da empresa) e 4 (Natureza jurídica).
- **Maria** — ChatGPT (OpenAI) no desenvolvimento da aba 6 (Cruzamento de
  duas categorias).
- **Ana Sofia** — ChatGPT (OpenAI) na revisão dos gráficos das abas
  2 (Distribuição do capital social) e 7 (Cauda superior).

Em todos os casos, as decisões analíticas, a escolha das técnicas e a
interpretação dos resultados são de responsabilidade do grupo, e algumas partes do código foram
gerado com apoio de IA foi revisado e testado pelos integrantes.
