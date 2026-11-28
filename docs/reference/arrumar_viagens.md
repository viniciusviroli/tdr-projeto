# Arrumar tabela de viagens

Converte os dados do formato largo para o formato longo.

## Uso

``` r
arrumar_viagens(dados)
```

## Argumentos

- dados:

  Tabela de viagens empilhadas.

## Valor

Um data frame com uma linha por unidade, ano e mês.

## Exemplos

``` r
viagens_long <- arrumar_viagens(
  empilhar_viagens(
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
)
```
