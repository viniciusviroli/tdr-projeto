test_that("resumo_unidade retorna resultado", {

  resultado <- resumo_unidade(
    bikestations
  )

  expect_gt(
    nrow(resultado),
    0
  )

})

test_that("resumo_categoria retorna categorias", {

  resultado <- resumo_categoria(
    bikestations
  )

  expect_gt(
    nrow(resultado),
    0
  )

})

test_that("resumo_ano retorna tres anos", {

  resultado <- resumo_ano(
    bikestations
  )

  expect_equal(
    nrow(resultado),
    3
  )

})

test_that("resumo_mes retorna resultado", {

  resultado <- resumo_mes(
    bikestations
  )

  expect_gt(
    nrow(resultado),
    0
  )

})
