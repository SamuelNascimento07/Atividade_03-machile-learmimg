# Questão 03 — Aula 03 — Dicionário de dados e exploração (EDA)

[← Anterior](README_questao_02.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_04.md)

## Prévia e escopo da questão
* **Referência:** Aula 03 — Dicionário de dados e exploração (EDA)
* **Síntese do enunciado:** Comparação entre `comp_petala` e `larg_petala` para separar `setosa`, interpretação da correlação 0,96, divergência de 2 linhas (36 e 39) em relação ao scikit-learn e sobreposição entre espécies.
* **Gráfico correspondente:** [graf_03_eda_histogramas_boxplots_q03.png](../graficos_numerados/graf_03_eda_histogramas_boxplots_q03.png) — *Histogramas e boxplots das 4 variáveis por espécie*

---

## Resposta completa e desenvolvimento

### Item (a) — Qual medida separa melhor `setosa` das demais?
**`comp_petala`** separa com maior folga relativa: a diferença entre a média de `versicolor` (**4,26 cm**) e `setosa` (**1,46 cm**) é **2,80 cm**, o que corresponde a **16,47 desvios-padrão** de `setosa` ($2,80 / 0,17 pprox 16,47$) e **5,96 desvios-padrão** de `versicolor` ($2,80 / 0,47 pprox 5,96$). Já em `larg_petala`, a diferença de médias é **1,09 cm** ($1,33 - 0,24$), equivalente a **9,91 desvios-padrão** de `setosa` ($1,09 / 0,11 pprox 9,91$) e **5,45 desvios-padrão** de `versicolor` ($1,09 / 0,20 = 5,45$).

### Item (b) — Correlação de 0,96 implica causalidade?
**Não.** Correlação não implica causalidade. As médias por espécie crescem juntas de `setosa` (1,46 cm e 0,24 cm) para `versicolor` (4,26 cm e 1,33 cm) e `virginica` (5,55 cm e 2,03 cm) porque a **espécie** atua como fator comum (genético/morfológico) que governa o tamanho da flor, e não porque aumentar o comprimento cause mecanicamente a largura.

### Item (c) — Linhas diferentes do scikit-learn e boa prática de registro
O notebook identificou **2 registros divergentes** (linhas 36 e 39 do CSV) em relação à cópia do `scikit-learn` (que corrigiu erros históricos de digitação da fonte original). O projeto manteve o arquivo original sem alterar os valores brutos. Uma boa prática exige **registrar a procedência, a divergência e a decisão tomada** no dicionário de dados / log do projeto.

### Item (d) — Sobreposição entre espécies e impacto nos erros
**`versicolor` e `virginica`** apresentam sobreposição nas distribuições, enquanto `setosa` fica bem isolada. Isso antecipa que a maioria dos erros de classificação ocorrerá na fronteira entre `versicolor` e `virginica`.

---

## Prévia visual do gráfico (Questão 03)

![Histogramas e boxplots das 4 variáveis por espécie](../graficos_numerados/graf_03_eda_histogramas_boxplots_q03.png)

* **Arquivo de imagem:** `graf_03_eda_histogramas_boxplots_q03.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
