# Dados de viagens em estações de bicicletas compartilhadas

Conjunto de dados arrumado contendo viagens mensais por estação, ano e
mês, além de informações do cadastro das estações.

## Uso

``` r
bikestations
```

## Formato

Um tibble com 288 linhas e 8 variáveis:

- codigo:

  Código da estação.

- nome:

  Nome da estação.

- entorno:

  Categoria do entorno da estação.

- vagas:

  Número de vagas disponíveis.

- ano:

  Ano da observação.

- mes:

  Mês da observação.

- viagens:

  Número de viagens registradas.

- viagens_relativas:

  Razão entre viagens e vagas.

## Fonte

Dados simulados fornecidos para atividades da disciplina Tecnologia de
Dados.

## Detalhes

Os meses sem registro permanecem como valores ausentes (`NA`) e não são
tratados como zero nas análises e resumos.
