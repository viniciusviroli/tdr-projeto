test_that("summary retorna conferencia por ano", {

  resultado <- summary(
    bikestations
  )

  expect_equal(
    nrow(resultado),
    3
  )

})

test_that("print gera saida esperada", {

  expect_snapshot(
    print(bikestations)
  )

})
