# Questão 12 — Aula 12 — Avaliação e validação II: métricas de regressão e validação cruzada

[← Anterior](README_questao_11.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_13.md)

## Prévia e escopo da questão
* **Referência:** Aula 12 — Avaliação e validação II: métricas de regressão e validação cruzada
* **Síntese do enunciado:** Cálculo de MAE e RMSE nas 5 primeiras flores da validação e por que RMSE > MAE, interpretação e fórmula do $R^2$, amplitude em 100 divisões e tamanho de cada dobra em 120 flores com 5 dobras.
* **Gráfico correspondente:** [graf_12_instabilidade_divisoes_e_cv5_q12.png](../graficos_numerados/graf_12_instabilidade_divisoes_e_cv5_q12.png) — *Instabilidade de divisões únicas e médias da validação cruzada de 5 dobras*

---

## Resposta completa e desenvolvimento

### Item (a) — MAE e RMSE nas 5 primeiras flores da validação
Erros absolutos: `0,161`, `0,001`, `0,028`, `0,274`, `0,012` cm.
* **MAE:**
  $$	ext{MAE} = rac{0,161 + 0,001 + 0,028 + 0,274 + 0,012}{5} = rac{0,476}{5} = \mathbf{0,0952	ext{ cm}}$$
* **RMSE:**
  $$	ext{RMSE} = \sqrt{rac{0,161^2 + 0,001^2 + 0,028^2 + 0,274^2 + 0,012^2}{5}} = \sqrt{rac{0,101926}{5}} = \sqrt{0,0203852} pprox \mathbf{0,1428	ext{ cm}}$$
* **Por que RMSE > MAE:** Elevar os erros ao quadrado antes de tirar a média faz erros maiores (como `0,274 cm`) pesarem proporcionalmente mais.

### Item (b) — Interpretação e fórmula do $R^2$
O modelo explica **98,2%** da variabilidade total de `comp_petala` em relação à média, dado por $R^2 = 1 - rac{SS_{	ext{res}}}{SS_{	ext{tot}}}$.

### Item (c) — Diferença entre pior e melhor divisão (em flores) e lição
* Em **30 flores** de validação, uma variação de `1,000 - 0,833 = 0,167` corresponde a cerca de **5 flores** ($30 	imes 0,167 pprox 5$).
* **Lição:** Uma única divisão aleatória em bases pequenas oscila bastante; a validação cruzada oferece avaliação mais estável.

### Item (d) — Leitura da comparação em CV e tamanho de cada dobra
A validação cruzada mostra que a **Regressão Logística (0,958)** supera com mais consistência o **k-NN (0,925)** do que sugeria um sorteio pontual. Com **120 flores** em **5 dobras**, cada dobra tem $rac{120}{5} = \mathbf{24	ext{ flores}}$.

---

## Prévia visual do gráfico (Questão 12)

![Instabilidade de divisões únicas e médias da validação cruzada de 5 dobras](../graficos_numerados/graf_12_instabilidade_divisoes_e_cv5_q12.png)

* **Arquivo de imagem:** `graf_12_instabilidade_divisoes_e_cv5_q12.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
