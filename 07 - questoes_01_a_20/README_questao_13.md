# Questão 13 — Aula 13 — Overfitting, underfitting, regularização e laboratório

[← Anterior](README_questao_12.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_14.md)

## Prévia e escopo da questão
* **Referência:** Aula 13 — Overfitting, underfitting, regularização e laboratório
* **Síntese do enunciado:** Diagnóstico de profundidade 1 vs. 6 nas sépalas, comportamento do Lasso com 20 colunas de ruído, regra de 1 desvio-padrão para escolher Regressão Logística (0,958) frente ao SVM (0,972 ± 0,026) e margem no teste (0,933 vs. meta >= 0,93).
* **Gráfico correspondente:** [graf_13_overfitting_e_comparacao_modelos_q13.png](../graficos_numerados/graf_13_overfitting_e_comparacao_modelos_q13.png) — *Curva de overfitting por profundidade e comparação CV 5x3 dos candidatos*

---

## Resposta completa e desenvolvimento

### Item (a) — Profundidade 1 vs. profundidade 6 (apenas sépalas)
* **Profundidade 1:** *Underfitting* (subajuste) — modelo simples demais com baixo desempenho no treino (**0,633**) e na validação (**0,617**); distância: $0,633 - 0,617 = \mathbf{0,016}$.
* **Profundidade 6:** *Overfitting* (sobreajuste) — alta acurácia no treino (**0,890**) e queda na validação (**0,725**); distância: $0,890 - 0,725 = \mathbf{0,165}$.

### Item (b) — Lasso com 20 colunas de ruído vs. projeto real
* O **Lasso (L1)** zera coeficientes irrelevantes (deixando **9** coeficientes diferentes de zero), filtrando colunas de ruído puro melhor que a regressão linear ou Ridge (que apenas encolhe os pesos).
* No projeto real da Iris não há 20 colunas de ruído sintético, mas poucas variáveis físicas relevantes, de modo que zerar features não é o objetivo principal.

### Item (c) — Escolha da Regressão Logística pela regra de 1 desvio-padrão
* Limite inferior de 1 desvio-padrão do melhor modelo (SVM): $0,972 - 0,026 = \mathbf{0,946}$.
* Como a **Regressão Logística (0,958)** fica acima de **0,946** (dentro de 1 desvio do melhor), aplica-se a regra de parcimônia e escolhe-se o modelo mais simples (**complexidade 1**).

### Item (d) — Margem no teste (0,933 vs. meta >= 0,93) e abertura única do teste
* A acurácia de **0,933** atinge a meta **>= 0,93** por margem estreita de **0,003** (0,3 ponto percentual).
* O teste deve ser aberto **uma única vez** para não contaminar decisões de modelagem e manter a estimativa de generalização imparcial.

---

## Prévia visual do gráfico (Questão 13)

![Curva de overfitting por profundidade e comparação CV 5x3 dos candidatos](../graficos_numerados/graf_13_overfitting_e_comparacao_modelos_q13.png)

* **Arquivo de imagem:** `graf_13_overfitting_e_comparacao_modelos_q13.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
