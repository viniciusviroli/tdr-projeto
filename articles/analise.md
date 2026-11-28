# Análise das viagens em estações de bicicletas compartilhadas

``` r

library(bikestations)
library(dplyr)
library(ggplot2)
```

``` r

dados <- bikestations

conferencia <- summary(dados)

n_unidades <- dplyr::n_distinct(dados$codigo)

unidade_sem_medicao <- dados |>
  dplyr::group_by(codigo, nome) |>
  dplyr::summarise(
    ausentes = sum(is.na(viagens)),
    .groups = "drop"
  ) |>
  dplyr::arrange(
    dplyr::desc(ausentes)
  ) |>
  dplyr::slice(1)

resumo_mes_dados <- bikestations::resumo_mes(dados)

mes_maior <- resumo_mes_dados |>
  dplyr::slice_max(
    media_relativa,
    n = 1
  )

mes_menor <- resumo_mes_dados |>
  dplyr::slice_min(
    media_relativa,
    n = 1
  )

resumo_anos <- bikestations::resumo_ano(dados)

media_2023 <- resumo_anos |>
  dplyr::filter(ano == 2023) |>
  dplyr::pull(media_relativa)

media_2025 <- resumo_anos |>
  dplyr::filter(ano == 2025) |>
  dplyr::pull(media_relativa)

variacao_2023_2025 <-
  100 * (media_2025 / media_2023 - 1)

categorias <- bikestations::resumo_categoria(dados)

cat_maior <- categorias |>
  dplyr::slice_max(
    media_relativa,
    n = 1
  )

cat_menor <- categorias |>
  dplyr::slice_min(
    media_relativa,
    n = 1
  )
```

## Os dados

Os dados deste pacote são simulados e representam viagens em estações de
bicicletas compartilhadas associadas ao login sorteado para a
disciplina.

O cadastro contém 8 unidades.

A unidade com maior número de meses sem registro foi Estação Mercês, com
3 meses sem medição.

Meses sem registro foram mantidos como valores ausentes (`NA`) e não
foram tratados como zero nas análises e resumos apresentados nesta
vinheta.

A conferência dos dados é apresentada a seguir.

``` r

conferencia
```

    # A tibble: 3 × 4
        ano linhas ausentes   soma
      <dbl>  <int>    <int>  <dbl>
    1  2023     96        4 120960
    2  2024     96        5 128241
    3  2025     96        2 149001

## Sazonalidade

O mês com maior média da medida relativa foi jan no ano 2025, com média
de 65,12.

O mês com menor média da medida relativa foi jun no ano 2023, com média
de 37,54.

``` r

ggplot(
  resumo_mes_dados,
  aes(
    x = mes,
    y = media_relativa,
    color = factor(ano),
    group = ano
  )
) +
  geom_line() +
  geom_point() +
  labs(
    x = "Mês",
    y = "Média relativa",
    color = "Ano"
  )
```

![](analise_files/figure-html/unnamed-chunk-3-1.png)

## Variação entre 2023 e 2025

A média da medida relativa apresentou variação de 19,54% entre 2023 e
2025.

``` r

resumo_anos
```

    # A tibble: 3 × 3
        ano media_relativa total_viagens
      <dbl>          <dbl>         <dbl>
    1  2023           46.2        120960
    2  2024           50.0        128241
    3  2025           55.3        149001

## Diferenças entre categorias

A categoria com maior média relativa foi Comercial, com média de 62,45.

A categoria com menor média relativa foi Parque, com média de 41,81.

``` r

categorias
```

    # A tibble: 3 × 4
      entorno     unidades total_viagens media_relativa
      <chr>          <int>         <dbl>          <dbl>
    1 Comercial          3        217218           62.4
    2 Parque             3         86634           41.8
    3 Residencial        2         94350           45.6
