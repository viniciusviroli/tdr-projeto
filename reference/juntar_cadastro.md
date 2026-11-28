# Juntar viagens e cadastro

Junta a tabela de viagens ao cadastro das estações de bicicletas
compartilhadas.

## Usage

``` r
juntar_cadastro(viagens, cadastro)
```

## Arguments

- viagens:

  Tabela de viagens em formato longo.

- cadastro:

  Tabela de cadastro das estações.

## Value

Um data frame contendo as informações de viagens e cadastro.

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

viagens_long <- arrumar_viagens(viagens)

viagens_cadastro <- juntar_cadastro(
  viagens_long,
  cadastro
)
```
