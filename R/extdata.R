#' Localiza arquivos de exemplo do pacote
#'
#' Retorna o caminho completo para um arquivo armazenado em
#' `inst/extdata`.
#'
#' @param arquivo Nome do arquivo.
#'
#' @returns Caminho completo para o arquivo.
#'
#' @examples
#' arquivo_extdata("cadastro.csv")
#'
#' @export
arquivo_extdata <- function(arquivo) {

  caminho <- system.file(
    "extdata",
    arquivo,
    package = "bikestations"
  )

  if (caminho == "") {
    rlang::abort(
      message = paste(
        "Arquivo nao encontrado:",
        arquivo
      ),
      class = "bikestations_arquivo_inexistente"
    )
  }

  caminho
}
