# Empilhar tabelas anuais de viagens

Combina as tabelas anuais de viagens em uma única tabela e acrescenta
uma coluna identificando o ano.

## Usage

``` r
empilhar_viagens(viagens_2023, viagens_2024, viagens_2025)
```

## Arguments

- viagens_2023:

  Tabela de viagens de 2023.

- viagens_2024:

  Tabela de viagens de 2024.

- viagens_2025:

  Tabela de viagens de 2025.

## Value

Um data frame contendo os três anos empilhados.

## Examples

``` r
viagens_todos <- empilhar_viagens(
  ler_viagens(
    arquivo_extdata("viagens_2023.csv")
  ),
  ler_viagens(
    arquivo_extdata("viagens_2024.csv")
  ),
  ler_viagens(
    arquivo_extdata("viagens_2025.csv")
  )
)
```
