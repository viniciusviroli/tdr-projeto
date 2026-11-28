test_that("arrumar_viagens cria objeto da classe bikestations", {

  viagens <- empilhar_viagens(
    ler_viagens(
      arquivo_extdata("viagens_2023.csv")
    ),
    ler_viagens(
      arquivo_extdata("viagens_2024.csv")
    ),
    ler_viagens(
      arquivo_extdata("viagens_2025.csv")
    )
  )

  resultado <- arrumar_viagens(viagens)

  expect_s3_class(
    resultado,
    "bikestations"
  )

})

test_that("arrumar_viagens valida colunas", {

  dados_invalidos <- data.frame(
    codigo = "BK01"
  )

  expect_error(
    arrumar_viagens(dados_invalidos),
    class = "bikestations_colunas_invalidas"
  )

})

test_that("calculo de viagens relativas cria coluna", {

  cadastro <- ler_cadastro()

  viagens <- empilhar_viagens(
    ler_viagens(
      arquivo_extdata("viagens_2023.csv")
    ),
    ler_viagens(
      arquivo_extdata("viagens_2024.csv")
    ),
    ler_viagens(
      arquivo_extdata("viagens_2025.csv")
    )
  ) |>
    arrumar_viagens() |>
    juntar_cadastro(cadastro)

  resultado <- calcular_viagens_relativas(
    viagens
  )

  expect_true(
    "viagens_relativas" %in% names(resultado)
  )

})

test_that("conferencia dos dados por ano", {

  resultado <- summary(bikestations)

  expect_equal(
    resultado$linhas,
    c(96, 96, 96)
  )

  expect_equal(
    resultado$ausentes,
    c(4, 5, 2)
  )

  expect_equal(
    resultado$soma,
    c(120960, 128241, 149001)
  )

})

