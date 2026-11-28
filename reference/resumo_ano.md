# Resumo por ano

Resume as viagens por ano. Meses sem registro são mantidos como valores
ausentes.

## Usage

``` r
resumo_ano(dados)
```

## Arguments

- dados:

  Objeto da classe bikestations contendo as viagens.

## Value

Um data frame com um resumo por ano.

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

resumo_ano(viagens)
#> # A tibble: 3 × 3
#>     ano media_relativa total_viagens
#>   <dbl>          <dbl>         <dbl>
#> 1  2023           46.2        120960
#> 2  2024           50.0        128241
#> 3  2025           55.3        149001
```
