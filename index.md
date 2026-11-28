# bikestations

## Descrição

O pacote **bikestations** fornece ferramentas para leitura,
transformação, conferência, resumo e análise de dados simulados de
viagens em estações de bicicletas compartilhadas.

O projeto foi desenvolvido para a disciplina **Tecnologia de Dados** e
organiza em um pacote R todas as etapas do fluxo de trabalho realizado
no trabalho intermediário: leitura, arrumação, análise, documentação,
testes, integração contínua e publicação de um site com pkgdown.

------------------------------------------------------------------------

## Dados

Os dados utilizados são simulados e foram disponibilizados para as
atividades da disciplina.

O pacote contém:

- funções para leitura dos arquivos originais;
- funções para transformação e arrumação;
- classe S3 `bikestations`;
- resumos por unidade, categoria, ano e mês;
- conjunto de dados documentado;
- vinheta reproduzindo a análise desenvolvida no trabalho intermediário.

------------------------------------------------------------------------

## Instalação

A instalação pode ser feita diretamente do GitHub com o pacote `pak`.

``` r

pak::pak("viniciusviroli/tdr-projeto@v0.1.0")
```

------------------------------------------------------------------------

## Exemplo

``` r

library(bikestations)

summary(bikestations)

resumo_ano(bikestations)
```

Exemplo de saída:

``` r

summary(bikestations)
```

``` text
# A tibble: 3 × 4
    ano linhas ausentes   soma
1  2023     96        4 120960
2  2024     96        5 128241
3  2025     96        2 149001
```

------------------------------------------------------------------------

## Site do pacote

O site está disponível em:

<https://viniciusviroli.github.io/tdr-projeto/>

O site contém:

- documentação das funções;
- conjunto de dados;
- vinheta da análise;
- referências organizadas por grupos.

------------------------------------------------------------------------

## Verificação do pacote

Resultado final de:

``` r

devtools::check()
```

``` text
0 errors
0 warnings
0 notes
```

------------------------------------------------------------------------

## Cobertura dos testes

A cobertura foi medida com o pacote `covr`.

``` text
Cobertura total: 93,56%
```

Todos os métodos S3, funções exportadas, erros de classe própria e o
snapshot do método [`print()`](https://rdrr.io/r/base/print.html) são
cobertos pelos testes automatizados.

------------------------------------------------------------------------

## Integração contínua

O projeto utiliza GitHub Actions para:

- execução automática do R CMD check;
- publicação automática do site com pkgdown;
- verificação em múltiplos sistemas operacionais e versões do R.

------------------------------------------------------------------------

## Uso de modelos de linguagem (LLMs)

Foi utilizado o Microsoft Copilot como ferramenta de apoio durante o
desenvolvimento do projeto.

O uso ocorreu principalmente em:

- interpretação dos requisitos das etapas;
- planejamento da estrutura do pacote;
- revisão de documentação e exemplos;
- configuração do pkgdown;
- configuração dos workflows do GitHub Actions;
- revisão dos testes automatizados.

Todas as sugestões receberam verificação manual antes de serem
incorporadas ao projeto.

A validação foi realizada por meio de:

- leitura do material da disciplina;
- leitura da documentação oficial dos pacotes utilizados;
- execução local dos exemplos;
- execução dos testes automatizados;
- execução do `devtools::check()`;
- validação pelos workflows do GitHub Actions.

------------------------------------------------------------------------

## Autor

Vinicius Viroli Pereira

Universidade Federal do Paraná
