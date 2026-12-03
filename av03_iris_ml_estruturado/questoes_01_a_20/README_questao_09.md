# Questão 09 — Aula 09 — Random Forest

[← Anterior](README_questao_08.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_10.md)

## Prévia e escopo da questão
* **Referência:** Aula 09 — Random Forest
* **Síntese do enunciado:** Fontes de aleatoriedade e estabilidade da Random Forest vs. árvore única, OOB (*out-of-bag*) e fração fora do bootstrap, escolha entre Regressão Linear e Random Forest de regressão e alto desvio de importância entre árvores.
* **Gráfico correspondente:** [graf_09_random_forest_estabilidade_importancia_q09.png](../graficos_numerados/graf_09_random_forest_estabilidade_importancia_q09.png) — *Distribuição de acurácia das árvores bootstrap e importância na Random Forest*

---

## Resposta completa e desenvolvimento

### Item (a) — Aleatoriedade e estabilidade da Random Forest
A aleatoriedade vem de dois mecanismos: **(1) *bootstrap*** (amostragem com reposição para cada árvore) e **(2) seleção aleatória de features** em cada divisão. Uma árvore isolada oscila bastante entre amostras (*bootstrap* com validação entre **0,767** e **0,967**, média **0,911**), enquanto a votação de **200 árvores** reduz a variância e alcança **0,933** na validação (**0,978** no OOB).

### Item (b) — Acurácia OOB e fração fora do *bootstrap*
* **OOB (*Out-of-Bag*):** Avalia cada observação apenas nas árvores que não a sortearam no *bootstrap*, fornecendo uma estimativa interna de generalização sem consumir dados de validação.
* **Fração fora:** Cerca de **1/3** (aproximadamente **36,8%**, ou $(1 - 1/n)^n pprox e^{-1}$ para $n$ grande).

### Item (c) — Regressão Linear vs. Random Forest de regressão e limitação de extrapolação
* **Escolha:** A **Regressão Linear** ($R^2 = 0,982$) é preferível à Random Forest ($R^2 = 0,983$) pela **parcimoniosidade/simplicidade e interpretabilidade**, já que o ganho de $R^2$ é de apenas **0,001**.
* **Limitação:** Modelos baseados em árvores não extrapolam além do intervalo de valores de $\hat{y}$ presente nas folhas de treino.

### Item (d) — Alto desvio da importância entre árvores
`comp_petala` e `larg_petala` são altamente correlacionadas. Quando uma árvore sorteia apenas uma delas nas primeiras divisões, ela absorve grande parte da importância; quando sorteia a outra, a importância se inverte, gerando desvio elevado entre árvores.

---

## Prévia visual do gráfico (Questão 09)

![Distribuição de acurácia das árvores bootstrap e importância na Random Forest](../graficos_numerados/graf_09_random_forest_estabilidade_importancia_q09.png)

* **Arquivo de imagem:** `graf_09_random_forest_estabilidade_importancia_q09.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
