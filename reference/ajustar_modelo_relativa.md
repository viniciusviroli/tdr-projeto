# Ajustar modelo para viagens relativas

Ajusta um modelo linear para o logaritmo das viagens relativas em função
do ano, do mês e da categoria de entorno.

## Usage

``` r
ajustar_modelo_relativa(dados)
```

## Arguments

- dados:

  Objeto da classe bikestations contendo as viagens.

## Value

Um tibble com a variação anual estimada e os limites inferior e superior
do intervalo de confiança.

## Details

A função devolve a variação média anual estimada e o respectivo
intervalo de confiança de 95%.

Meses sem registro permanecem como valores ausentes (`NA`) e são
removidos do ajuste do modelo.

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

ajustar_modelo_relativa(viagens)
#> # A tibble: 1 × 3
#>   variacao_anual limite_inferior limite_superior
#>            <dbl>           <dbl>           <dbl>
#> 1         0.0939          0.0777           0.110
```
