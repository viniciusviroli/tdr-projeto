# Resumo por mês

Resume a sazonalidade das viagens por mês e ano. Meses sem registro
permanecem ausentes e são ignorados no cálculo das médias.

## Usage

``` r
resumo_mes(dados)
```

## Arguments

- dados:

  Objeto da classe bikestations contendo as viagens.

## Value

Um data frame com a média das viagens relativas por mês.

## Examples

``` r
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
  juntar_cadastro(cadastro) |>
  calcular_viagens_relativas()

resumo_mes(viagens)
#> # A tibble: 36 × 3
#>      ano mes   media_relativa
#>    <dbl> <fct>          <dbl>
#>  1  2023 jan             54.3
#>  2  2023 fev             53.0
#>  3  2023 mar             50.2
#>  4  2023 abr             46.7
#>  5  2023 mai             41.5
#>  6  2023 jun             37.5
#>  7  2023 jul             38.8
#>  8  2023 ago             41.3
#>  9  2023 set             46.3
#> 10  2023 out             47.3
#> # ℹ 26 more rows
```
