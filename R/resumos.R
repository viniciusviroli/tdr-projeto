#' Resumo por unidade
#'
#' Calcula estatísticas resumidas por estação de bicicletas.
#' Meses sem registro são mantidos como valores ausentes e não são
#' considerados nos cálculos das médias.
#'
#' @param dados Objeto da classe bikestations contendo as viagens.
#'
#' @returns Um data frame com um resumo por unidade.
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
#' resumo_unidade(viagens)
#'
#' @export
resumo_unidade <- function(dados) {

  dados |>
    dplyr::group_by(
      .data$codigo,
      .data$nome,
      .data$entorno
    ) |>
    dplyr::summarise(
      meses_com_registro = sum(!is.na(.data$viagens)),
      total_viagens = sum(
        .data$viagens,
        na.rm = TRUE
      ),
      media_relativa = mean(
        .data$viagens_relativas,
        na.rm = TRUE
      ),
      .groups = "drop"
    ) |>
    dplyr::arrange(
      dplyr::desc(.data$media_relativa)
    )

}

#' Resumo por categoria
#'
#' Resume as viagens por categoria de entorno.
#' Meses sem registro são mantidos como valores ausentes e não são
#' tratados como zero.
#'
#' @param dados Objeto da classe bikestations contendo as viagens.
#'
#' @returns Um data frame com um resumo por categoria.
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
#' resumo_categoria(viagens)
#'
#' @export
resumo_categoria <- function(dados) {

  dados |>
    dplyr::group_by(.data$entorno) |>
    dplyr::summarise(
      unidades = dplyr::n_distinct(
        .data$codigo
      ),
      total_viagens = sum(
        .data$viagens,
        na.rm = TRUE
      ),
      media_relativa = mean(
        .data$viagens_relativas,
        na.rm = TRUE
      ),
      .groups = "drop"
    )

}

#' Resumo por ano
#'
#' Resume as viagens por ano.
#' Meses sem registro são mantidos como valores ausentes.
#'
#' @param dados Objeto da classe bikestations contendo as viagens.
#'
#' @returns Um data frame com um resumo por ano.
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
#' resumo_ano(viagens)
#'
#' @export
resumo_ano <- function(dados) {

  dados |>
    dplyr::group_by(.data$ano) |>
    dplyr::summarise(
      media_relativa = mean(
        .data$viagens_relativas,
        na.rm = TRUE
      ),
      total_viagens = sum(
        .data$viagens,
        na.rm = TRUE
      ),
      .groups = "drop"
    )

}

#' Resumo por mês
#'
#' Resume a sazonalidade das viagens por mês e ano.
#' Meses sem registro permanecem ausentes e são ignorados no cálculo
#' das médias.
#'
#' @param dados Objeto da classe bikestations contendo as viagens.
#'
#' @returns Um data frame com a média das viagens relativas por mês.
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
#' resumo_mes(viagens)
#'
#' @export
resumo_mes <- function(dados) {

  dados |>
    dplyr::group_by(
      .data$ano,
      .data$mes
    ) |>
    dplyr::summarise(
      media_relativa = mean(
        .data$viagens_relativas,
        na.rm = TRUE
      ),
      .groups = "drop"
    )

}
