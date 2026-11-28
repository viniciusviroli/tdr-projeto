#' Ler cadastro de estações
#'
#' Lê o arquivo de cadastro das estações de bicicletas compartilhadas.
#'
#' @param arquivo Caminho para o arquivo de cadastro.
#' Por padrão utiliza o arquivo fornecido pelo pacote.
#'
#' @returns Um data frame com o cadastro das estações.
#'
#' @examples
#' cadastro <- ler_cadastro()
#' head(cadastro)
#'
#' @export
ler_cadastro <- function(
    arquivo = arquivo_extdata("cadastro.csv")
) {

  if (!file.exists(arquivo)) {
    rlang::abort(
      message = paste(
        "Arquivo nao encontrado:",
        arquivo
      ),
      class = "bikestations_arquivo_inexistente"
    )
  }

  readr::read_delim(
    arquivo,
    delim = ";",
    locale = readr::locale(
      encoding = "Latin1"
    ),
    col_types = readr::cols(
      codigo = readr::col_character(),
      nome = readr::col_character(),
      entorno = readr::col_character(),
      vagas = readr::col_integer()
    )
  )

}

#' Ler dados de viagens
#'
#' Lê um arquivo anual de viagens das estações de bicicletas
#' compartilhadas.
#'
#' @param arquivo Caminho para o arquivo de viagens.
#' Por padrão utiliza o arquivo de 2023 fornecido pelo pacote.
#'
#' @returns Um data frame contendo as viagens mensais por estação.
#'
#' @examples
#' viagens <- ler_viagens()
#' head(viagens)
#'
#' @export
ler_viagens <- function(
    arquivo = arquivo_extdata("viagens_2023.csv")
) {

  if (!file.exists(arquivo)) {
    rlang::abort(
      message = paste(
        "Arquivo nao encontrado:",
        arquivo
      ),
      class = "bikestations_arquivo_inexistente"
    )
  }

  readr::read_delim(
    arquivo,
    delim = ";",
    locale = readr::locale(
      encoding = "Latin1"
    ),
    na = "-",
    col_types = readr::cols(
      codigo = readr::col_character(),
      jan = readr::col_double(),
      fev = readr::col_double(),
      mar = readr::col_double(),
      abr = readr::col_double(),
      mai = readr::col_double(),
      jun = readr::col_double(),
      jul = readr::col_double(),
      ago = readr::col_double(),
      set = readr::col_double(),
      out = readr::col_double(),
      nov = readr::col_double(),
      dez = readr::col_double()
    )
  )

}
