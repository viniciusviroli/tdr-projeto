test_that("arquivo_extdata encontra arquivo existente", {

  caminho <- arquivo_extdata("cadastro.csv")

  expect_true(file.exists(caminho))

})

test_that("arquivo_extdata gera erro para arquivo inexistente", {

  expect_error(
    arquivo_extdata("arquivo_inexistente.csv"),
    class = "bikestations_arquivo_inexistente"
  )

})
