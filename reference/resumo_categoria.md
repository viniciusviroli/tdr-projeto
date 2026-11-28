# Resumo por categoria

Resume as viagens por categoria de entorno. Meses sem registro são
mantidos como valores ausentes e não são tratados como zero.

## Usage

``` r
resumo_categoria(dados)
```

## Arguments

- dados:

  Objeto da classe bikestations contendo as viagens.

## Value

Um data frame com um resumo por categoria.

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

resumo_categoria(viagens)
#> # A tibble: 3 × 4
#>   entorno     unidades total_viagens media_relativa
#>   <chr>          <int>         <dbl>          <dbl>
#> 1 Comercial          3        217218           62.4
#> 2 Parque             3         86634           41.8
#> 3 Residencial        2         94350           45.6
```
