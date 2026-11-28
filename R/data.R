#' Dados de viagens em estações de bicicletas compartilhadas
#'
#' Conjunto de dados arrumado contendo viagens mensais por estação,
#' ano e mês, além de informações do cadastro das estações.
#'
#' Os meses sem registro permanecem como valores ausentes (`NA`) e
#' não são tratados como zero nas análises e resumos.
#'
#' @format Um tibble com 288 linhas e 8 variáveis:
#' \describe{
#'   \item{codigo}{Código da estação.}
#'   \item{nome}{Nome da estação.}
#'   \item{entorno}{Categoria do entorno da estação.}
#'   \item{vagas}{Número de vagas disponíveis.}
#'   \item{ano}{Ano da observação.}
#'   \item{mes}{Mês da observação.}
#'   \item{viagens}{Número de viagens registradas.}
#'   \item{viagens_relativas}{Razão entre viagens e vagas.}
#' }
#'
#' @source Dados simulados fornecidos para atividades da disciplina
#' Tecnologia de Dados.
"bikestations"
