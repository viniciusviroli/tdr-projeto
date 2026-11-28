test_that("modelo retorna estimativa", {

  resultado <- ajustar_modelo_relativa(
    bikestations
  )

  expect_equal(
    nrow(resultado),
    1
  )

  expect_true(
    "variacao_anual" %in% names(resultado)
  )

})

