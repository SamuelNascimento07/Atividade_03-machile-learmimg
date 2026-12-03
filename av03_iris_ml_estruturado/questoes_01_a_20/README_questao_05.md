# Questão 05 — Aula 05 — Escala, codificação, divisão e pipeline

[← Anterior](README_questao_04.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_06.md)

## Prévia e escopo da questão
* **Referência:** Aula 05 — Escala, codificação, divisão e pipeline
* **Síntese do enunciado:** Significado de divisão estratificada, cálculos de z-score (`comp_sepala = 6,7 cm`) e Min-Max (`comp_petala = 4,0 cm`), papel do `Pipeline` contra vazamento e one-hot encoding com `drop='first'`.
* **Gráfico correspondente:** [graf_05_escalonamento_treino_q05.png](../graficos_numerados/graf_05_escalonamento_treino_q05.png) — *Distribuição das features antes e após StandardScaler e MinMaxScaler*

---

## Resposta completa e desenvolvimento

### Item (a) — Divisão estratificada e importância nesta base
Divisão estratificada preserva a **mesma proporção de classes** (1/3 de cada espécie: 30 no treino, 10 na validação e 10 no teste) em cada subconjunto. Como a base tem apenas **150 flores**, isso evita que alguma espécie fique desbalanceada ou sub-representada nas avaliações.

### Item (b) — Cálculos de padronização (z-score) e Min-Max
* **Z-score (`comp_sepala = 6,7 cm`, média `5,837`, desvio `0,861`):**
  $$z = rac{6,7 - 5,837}{0,861} = rac{0,863}{0,861} pprox \mathbf{1,002}$$
* **Min-Max (`comp_petala = 4,0 cm`, mín `1,10`, máx `6,90`):**
  $$x_{	ext{norm}} = rac{4,0 - 1,10}{6,90 - 1,10} = rac{2,90}{5,80} = \mathbf{0,500}$$

### Item (c) — Por que usar apenas estatísticas do treino e como o `Pipeline` garante isso
Se médias, desvios, mínimos ou máximos incluíssem validação ou teste, haveria vazamento de informação sobre a distribuição avaliada. O `Pipeline` (e `ColumnTransformer`) executa `.fit()` exclusivamente no treino e aplica `.transform()` com os parâmetros aprendidos à validação, ao teste e a novos dados.

### Item (d) — One-hot com `drop='first'` e por que não usar 0, 1 e 2
* Gera **2 colunas** binárias (a 3ª espécie fica implícita quando ambas valem 0, evitando redundância/colinearidade).
* Usar **0, 1 e 2** impõe uma **ordem e distância numérica artificial** (como se `virginica` = 2 fosse "maior" que `setosa` = 0 ou a média entre 0 e 2 fosse 1) em categorias nominais sem ordem.

---

## Prévia visual do gráfico (Questão 05)

![Distribuição das features antes e após StandardScaler e MinMaxScaler](../graficos_numerados/graf_05_escalonamento_treino_q05.png)

* **Arquivo de imagem:** `graf_05_escalonamento_treino_q05.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
