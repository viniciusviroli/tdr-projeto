#' @export
print.bikestations <- function(x, ...) {

  unidades <- dplyr::n_distinct(x$codigo)

  anos <- dplyr::n_distinct(x$ano)

  meses_sem_registro <- sum(is.na(x$viagens))

  cat(
    "Objeto bikestations:",
    unidades, "unidades,",
    anos, "anos e",
    meses_sem_registro,
    "meses sem registro.\n\n"
  )

  NextMethod()

}

#' @export
summary.bikestations <- function(object, ...) {

  object |>
    dplyr::group_by(.data$ano) |>
    dplyr::summarise(
      linhas = dplyr::n(),
      ausentes = sum(is.na(.data$viagens)),
      soma = sum(
        .data$viagens,
        na.rm = TRUE
      ),
      .groups = "drop"
    )

}
