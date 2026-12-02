# =============================================================
# 03_publicar.R - envia o aplicativo para o shinyapps.io
#
# Antes de rodar pela primeira vez, conecte a sua conta no Console do R,
# com o comando que o proprio site entrega (Account > Tokens > Show):
#   rsconnect::setAccountInfo(name = "...", token = "...", secret = "...")
# O token e uma senha: NAO o escreva neste arquivo nem em nenhum outro
# do repositorio, que e publico.
#
# Depois, com a pasta do projeto como diretorio de trabalho:
#   source("scripts/03_publicar.R")
# =============================================================

if (!requireNamespace("rsconnect", quietly = TRUE)) install.packages("rsconnect")

stopifnot(
  "Rode a partir da pasta do projeto (a que tem o app.R)" = file.exists("app.R"),
  "Conecte a conta antes: veja o comentario no topo do script" =
    nrow(rsconnect::accounts()) > 0
)

# Lista explicita: so o que o app le em execucao. Relatorio, scripts e
# arquivos locais ficam de fora do envio.
arquivos <- c(
  "app.R",
  list.files("R", pattern = "\\.R$", full.names = TRUE),
  "dados/tratados/companies.rds"
)
stopifnot(all(file.exists(arquivos)))

rsconnect::deployApp(
  appDir   = ".",
  appFiles = arquivos,
  appName  = "brazilian-companies",
  appTitle = "Empresas brasileiras - capital social"
)
