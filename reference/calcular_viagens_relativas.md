# Calcular viagens relativas

Calcula a razão entre o número de viagens e a quantidade de vagas
disponível em cada estação.

## Usage

``` r
calcular_viagens_relativas(dados)
```

## Arguments

- dados:

  Tabela contendo as viagens e o cadastro das estações.

## Value

Um data frame com a coluna de viagens relativas.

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
)

viagens_relativas <- viagens |>
  arrumar_viagens() |>
  juntar_cadastro(cadastro) |>
  calcular_viagens_relativas()
```
