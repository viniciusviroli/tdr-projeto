test_that("ler_cadastro retorna data frame", {

  cadastro <- ler_cadastro()

  expect_s3_class(cadastro, "data.frame")

  expect_true(
    all(
      c(
        "codigo",
        "nome",
        "entorno",
        "vagas"
      ) %in% names(cadastro)
    )
  )

})

test_that("ler_viagens retorna data frame", {

  viagens <- ler_viagens()

  expect_s3_class(viagens, "data.frame")

  expect_true(
    "codigo" %in% names(viagens)
  )

})
