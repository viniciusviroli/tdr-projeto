#' @importFrom rlang .data
NULL

#' Empilhar tabelas anuais de viagens
#'
#' Combina as tabelas anuais de viagens em uma única tabela e
#' acrescenta uma coluna identificando o ano.
#'
#' @param viagens_2023 Tabela de viagens de 2023.
#' @param viagens_2024 Tabela de viagens de 2024.
#' @param viagens_2025 Tabela de viagens de 2025.
#'
#' @returns Um data frame contendo os três anos empilhados.
#'
#' @examples
#' viagens_todos <- empilhar_viagens(
#'   ler_viagens(
#'     arquivo_extdata("viagens_2023.csv")
#'   ),
#'   ler_viagens(
#'     arquivo_extdata("viagens_2024.csv")
#'   ),
#'   ler_viagens(
#'     arquivo_extdata("viagens_2025.csv")
#'   )
#' )
#'
#' @export
empilhar_viagens <- function(
    viagens_2023,
    viagens_2024,
    viagens_2025
) {

  dplyr::bind_rows(
    dplyr::mutate(
      viagens_2023,
      ano = 2023
    ),
    dplyr::mutate(
      viagens_2024,
      ano = 2024
    ),
    dplyr::mutate(
      viagens_2025,
      ano = 2025
    )
  )

}

#' Arrumar tabela de viagens
#'
#' Converte os dados do formato largo para o formato longo.
#'
#' @param dados Tabela de viagens empilhadas.
#'
#' @returns Um data frame com uma linha por unidade, ano e mês.
#'
#' @examples
#' viagens_long <- arrumar_viagens(
#'   empilhar_viagens(
#'     ler_viagens(
#'       arquivo_extdata("viagens_2023.csv")
#'     ),
#'     ler_viagens(
#'       arquivo_extdata("viagens_2024.csv")
#'     ),
#'     ler_viagens(
#'       arquivo_extdata("viagens_2025.csv")
#'     )
#'   )
#' )
#'
#' @export
arrumar_viagens <- function(dados) {

  colunas_esperadas <- c(
    "codigo",
    "jan", "fev", "mar", "abr",
    "mai", "jun", "jul", "ago",
    "set", "out", "nov", "dez",
    "ano"
  )

  if (!all(colunas_esperadas %in% names(dados))) {
    rlang::abort(
      "Tabela sem as colunas esperadas.",
      class = "bikestations_colunas_invalidas"
    )
  }

  ordem_meses <- c(
    "jan", "fev", "mar", "abr",
    "mai", "jun", "jul", "ago",
    "set", "out", "nov", "dez"
  )

  resultado <- dados |>
    tidyr::pivot_longer(
      cols = c(
        "jan", "fev", "mar", "abr",
        "mai", "jun", "jul", "ago",
        "set", "out", "nov", "dez"
      ),
      names_to = "mes",
      values_to = "viagens"
    ) |>
    dplyr::mutate(
      mes = factor(
        .data$mes,
        levels = ordem_meses
      )
    )

  class(resultado) <- c(
    "bikestations",
    class(resultado)
  )

  resultado

}

#' Juntar viagens e cadastro
#'
#' Junta a tabela de viagens ao cadastro das estações de bicicletas
#' compartilhadas.
#'
#' @param viagens Tabela de viagens em formato longo.
#' @param cadastro Tabela de cadastro das estações.
#'
#' @returns Um data frame contendo as informações de viagens e cadastro.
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
#' )
#'
#' viagens_long <- arrumar_viagens(viagens)
#'
#' viagens_cadastro <- juntar_cadastro(
#'   viagens_long,
#'   cadastro
#' )
#'
#' @export
juntar_cadastro <- function(
    viagens,
    cadastro
) {

  if (!"codigo" %in% names(cadastro)) {
    rlang::abort(
      "Tabela de cadastro sem coluna codigo.",
      class = "bikestations_colunas_invalidas"
    )
  }

  viagens |>
    dplyr::left_join(
      cadastro,
      by = "codigo",
      relationship = "many-to-one"
    ) |>
    dplyr::select(
      dplyr::all_of(
        c(
          "codigo",
          "nome",
          "entorno",
          "vagas"
        )
      ),
      dplyr::everything()
    )

}

#' Calcular viagens relativas
#'
#' Calcula a razão entre o número de viagens e a quantidade de vagas
#' disponível em cada estação.
#'
#' @param dados Tabela contendo as viagens e o cadastro das estações.
#'
#' @returns Um data frame com a coluna de viagens relativas.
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
#' )
#'
#' viagens_relativas <- viagens |>
#'   arrumar_viagens() |>
#'   juntar_cadastro(cadastro) |>
#'   calcular_viagens_relativas()
#'
#' @export
calcular_viagens_relativas <- function(
    dados
) {

  dados |>
    dplyr::mutate(
      viagens_relativas =
        .data$viagens / .data$vagas
    )

}

