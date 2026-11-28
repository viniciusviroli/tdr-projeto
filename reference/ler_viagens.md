# Ler dados de viagens

Lê um arquivo anual de viagens das estações de bicicletas
compartilhadas.

## Usage

``` r
ler_viagens(arquivo = arquivo_extdata("viagens_2023.csv"))
```

## Arguments

- arquivo:

  Caminho para o arquivo de viagens. Por padrão utiliza o arquivo de
  2023 fornecido pelo pacote.

## Value

Um data frame contendo as viagens mensais por estação.

## Examples

``` r
viagens <- ler_viagens()
head(viagens)
#> # A tibble: 6 × 13
#>   codigo   jan   fev   mar   abr   mai   jun   jul   ago   set   out   nov   dez
#>   <chr>  <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#> 1 BK01     534   539   518   551   452   441   470   489   469   576   635   588
#> 2 BK02    1480  1476  1435  1382  1101  1046  1171  1128  1163  1281  1303  1355
#> 3 BK04    2161  2210  1893  2016  1668  1655  1537  1775  1916  1779  1934  1876
#> 4 BK05    1900  1900  1707  1460  1431  1231  1388  1191  1692  1674  1926  1566
#> 5 BK06     570   526   464   471   432   365   384    NA   546   503   513   461
#> 6 BK07    2838  2620  2622  2246  1968  1772  1812  1996  2325  2284    NA  2591
```
