# Resumo por unidade

Calcula estatísticas resumidas por estação de bicicletas. Meses sem
registro são mantidos como valores ausentes e não são considerados nos
cálculos das médias.

## Usage

``` r
resumo_unidade(dados)
```

## Arguments

- dados:

  Objeto da classe bikestations contendo as viagens.

## Value

Um data frame com um resumo por unidade.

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

resumo_unidade(viagens)
#> # A tibble: 8 × 6
#>   codigo nome            entorno meses_com_registro total_viagens media_relativa
#>   <chr>  <chr>           <chr>                <int>         <dbl>          <dbl>
#> 1 BK05   Estação Ahú     Comerc…                 35         61014           69.7
#> 2 BK07   Estação Guaíra  Comerc…                 34         84198           63.5
#> 3 BK04   Estação Água V… Comerc…                 35         72006           54.1
#> 4 BK02   Estação Tarumã  Reside…                 36         50585           46.8
#> 5 BK08   Estação Mercês  Parque                  33         48459           44.5
#> 6 BK09   Estação Sítio … Reside…                 34         43765           44.4
#> 7 BK06   Estação Uberaba Parque                  34         17581           43.1
#> 8 BK01   Estação Pilarz… Parque                  36         20594           38.1
```
