# Localiza arquivos de exemplo do pacote

Retorna o caminho completo para um arquivo armazenado em `inst/extdata`.

## Usage

``` r
arquivo_extdata(arquivo)
```

## Arguments

- arquivo:

  Nome do arquivo.

## Value

Caminho completo para o arquivo.

## Examples

``` r
arquivo_extdata("cadastro.csv")
#> [1] "/home/runner/work/_temp/Library/bikestations/extdata/cadastro.csv"
```
