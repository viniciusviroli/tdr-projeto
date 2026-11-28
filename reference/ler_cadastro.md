# Ler cadastro de estações

Lê o arquivo de cadastro das estações de bicicletas compartilhadas.

## Usage

``` r
ler_cadastro(arquivo = arquivo_extdata("cadastro.csv"))
```

## Arguments

- arquivo:

  Caminho para o arquivo de cadastro. Por padrão utiliza o arquivo
  fornecido pelo pacote.

## Value

Um data frame com o cadastro das estações.

## Examples

``` r
cadastro <- ler_cadastro()
head(cadastro)
#> # A tibble: 6 × 4
#>   codigo nome               entorno     vagas
#>   <chr>  <chr>              <chr>       <int>
#> 1 BK01   Estação Pilarzinho Parque         15
#> 2 BK02   Estação Tarumã     Residencial    30
#> 3 BK03   Estação Boqueirão  Residencial    35
#> 4 BK04   Estação Água Verde Comercial      38
#> 5 BK05   Estação Ahú        Comercial      25
#> 6 BK06   Estação Uberaba    Parque         12
```
