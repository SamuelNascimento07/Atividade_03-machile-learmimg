# Questão 16 — Aula 16 — Agrupamento hierárquico, DBSCAN e comparação

[← Anterior](README_questao_15.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_17.md)

## Prévia e escopo da questão
* **Referência:** Aula 16 — Agrupamento hierárquico, DBSCAN e comparação
* **Síntese do enunciado:** Silhueta alta (0,503) da ligação `single` (100 / 49 / 1) e leitura do dendrograma, parâmetros `eps` e `min_samples` do DBSCAN, rejeição de `eps=0,3` (120/150 ruído) e verificação de `eps=0,7` (8/150 ruído), comparação com K-Means e escolha do método.
* **Gráfico correspondente:** [graf_16_dendrograma_e_dbscan_formas_q16.png](../graficos_numerados/graf_16_dendrograma_e_dbscan_formas_q16.png) — *Dendrograma hierárquico (Ward) e agrupamento DBSCAN em formas não lineares*

---

## Resposta completa e desenvolvimento

### Item (a) — Silhueta 0,503 na ligação `single` e leitura do dendrograma
* A ligação `single` isolou apenas **1 ponto extremo** em um grupo próprio (`100 / 49 / 1`), elevando a média da silhueta (**0,503**) apesar de produzir partição desbalanceada por encadeamento.
* O **dendrograma** exibe a sequência de fusões e as alturas de distância em que grupos são unidos, ajudando a identificar cortes naturais.

### Item (b) — Parâmetros do DBSCAN, `eps=0,3` e `eps=0,7`
* **`eps`:** Raio de vizinhança ao redor de um ponto; **`min_samples`:** Mínimo de pontos dentro de `eps` para caracterizar densidade central.
* **`eps = 0,3`:** Gerou **120** pontos de ruído em 150 flores (**80,0%**), violando o limite de **<= 10%** de ruído.
* **`eps = 0,7`:** Com **8** pontos de ruído em 150 flores, a taxa de ruído é $rac{8}{150} pprox \mathbf{5,33\%}$ (<= 10%), formando **2 grupos** válidos.

### Item (c) — K-Means vs. DBSCAN em formas não esféricas
O **K-Means** assume grupos convexos/esféricos ao redor de centroides e falha em formas curvas ou concêntricas (como luas e círculos). O **DBSCAN** agrupa por conectividade de densidade local, acompanhando contornos irregulares.

### Item (d) — Escolha do método conforme o objetivo
* **Para 3 grupos alinhados às 3 espécies:** **K-Means** ou **Hierárquico (`ward`)** com $k=3$ (ARI ~ 0,615–0,620).
* **Para estrutura natural de densidade:** **DBSCAN** (`eps = 0,7`, silhueta ~ 0,610), evidenciando a separação nítida de `setosa` frente ao bloco denso `versicolor`/`virginica`.

---

## Prévia visual do gráfico (Questão 16)

![Dendrograma hierárquico (Ward) e agrupamento DBSCAN em formas não lineares](../graficos_numerados/graf_16_dendrograma_e_dbscan_formas_q16.png)

* **Arquivo de imagem:** `graf_16_dendrograma_e_dbscan_formas_q16.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
