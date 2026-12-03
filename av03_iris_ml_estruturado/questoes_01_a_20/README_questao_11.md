# Questão 11 — Aula 11 — Avaliação e validação I: métricas de classificação

[← Anterior](README_questao_10.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_12.md)

## Prévia e escopo da questão
* **Referência:** Aula 11 — Avaliação e validação I: métricas de classificação
* **Síntese do enunciado:** Cálculo de VP, FN, FP, VN, precisão, recall e F1 para `versicolor`, acurácia global e diferença entre média macro e ponderada, AUC e sua independência de limiar, e cálculo de custo por limiar.
* **Gráfico correspondente:** [graf_11_matriz_confusao_e_custos_q11.png](../graficos_numerados/graf_11_matriz_confusao_e_custos_q11.png) — *Matriz de confusão na validação e custos hipotéticos por limiar*

---

## Resposta completa e desenvolvimento

### Item (a) — `versicolor` na matriz de confusão (acertos na diagonal: 10 setosa, 9 versicolor, 9 virginica; 1 erro versicolor→virginica e 1 virginica→versicolor)
* **VP = 9**, **FN = 1**, **FP = 1**, **VN = 19** ($10 + 0 + 0 + 9$).
* **Precisão:** $rac{9}{9 + 1} = \mathbf{0,900}$ (90,0%).
* **Recall:** $rac{9}{9 + 1} = \mathbf{0,900}$ (90,0%).
* **F1:** $2 	imes rac{0,900 	imes 0,900}{0,900 + 0,900} = \mathbf{0,900}$.

### Item (b) — Acurácia global e média macro vs. ponderada
* **Acurácia global:** $rac{10 + 9 + 9}{30} = rac{28}{30} pprox \mathbf{0,933}$ (93,3%).
* **Macro vs. ponderada:** A média **macro** tira a média simples entre as classes (cada espécie pesa igual); a média **ponderada** pondera cada classe pelo número de amostras reais (suporte).

### Item (c) — O que a AUC mede e independência de limiar
A **AUC** mede a capacidade de ordenação/separação entre classes ao longo de **todos os limiares possíveis** (de 0 a 1), resumindo o desempenho de ranqueamento sem depender de um único ponto de corte.

### Item (d) — Custos (`FN = 5`, `FP = 1`) e limiar teórico
* **Limiar 0,50 (2 FN, 1 FP):** $(2 	imes 5) + (1 	imes 1) = 10 + 1 = \mathbf{11}$.
* **Limiar 0,70 (6 FN, 0 FP):** $(6 	imes 5) + (0 	imes 1) = 30 + 0 = \mathbf{30}$.
* **Limiar teórico:** $rac{	ext{Custo FP}}{	ext{Custo FP} + 	ext{Custo FN}} = rac{1}{1 + 5} = rac{1}{6} pprox \mathbf{0,167}$.

---

## Prévia visual do gráfico (Questão 11)

![Matriz de confusão na validação e custos hipotéticos por limiar](../graficos_numerados/graf_11_matriz_confusao_e_custos_q11.png)

* **Arquivo de imagem:** `graf_11_matriz_confusao_e_custos_q11.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
