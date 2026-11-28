#' Ajustar modelo para viagens relativas
#'
#' Ajusta um modelo linear para o logaritmo das viagens relativas em
#' função do ano, do mês e da categoria de entorno.
#'
#' A função devolve a variação média anual estimada e o respectivo
#' intervalo de confiança de 95%.
#'
#' Meses sem registro permanecem como valores ausentes (`NA`) e são
#' removidos do ajuste do modelo.
#'
#' @param dados Objeto da classe bikestations contendo as viagens.
#'
#' @returns Um tibble com a variação anual estimada e os limites
#' inferior e superior do intervalo de confiança.
#'
#' @examples
#' cadastro <- ler_cadastro()
#'
#' viagens <- empilhar_viagens(
#'   ler_viagens(
#'     arquivo_extdata("viagens_2023.csv")
#'   ),
#'   ler_viagens(
#'     arquivo_extdata("viagens_2024.csv")
#'   ),
#'   ler_viagens(
#'     arquivo_extdata("viagens_2025.csv")
#'   )
#' ) |>
#'   arrumar_viagens() |>
#'   juntar_cadastro(cadastro) |>
#'   calcular_viagens_relativas()
#'
#' ajustar_modelo_relativa(viagens)
#'
#' @export
ajustar_modelo_relativa <- function(dados) {

  dados_modelo <- dados |>
    dplyr::filter(
      !is.na(.data$viagens_relativas),
      .data$viagens_relativas > 0
    )

  modelo <- stats::lm(
    log(viagens_relativas) ~
      ano +
      mes +
      entorno,
    data = dados_modelo
  )

  coef_ano <-
    stats::coef(modelo)[["ano"]]

  variacao_anual <-
    exp(coef_ano) - 1

  ic_ano <-
    stats::confint(modelo)["ano", ]

  ic_prop <-
    exp(ic_ano) - 1

  tibble::tibble(
    variacao_anual = variacao_anual,
    limite_inferior = ic_prop[1],
    limite_superior = ic_prop[2]
  )

}
