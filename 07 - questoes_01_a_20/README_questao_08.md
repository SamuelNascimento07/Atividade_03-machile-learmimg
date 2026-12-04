# Questão 08 — Aula 08 — k-NN e árvore de decisão

[← Anterior](README_questao_07.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_09.md)

## Prévia e escopo da questão
* **Referência:** Aula 08 — k-NN e árvore de decisão
* **Síntese do enunciado:** Comportamento de $k=1$ (treino 1,000 vs. validação 0,900), sensibilidade à escala no k-NN vs. árvore, cálculo do índice de Gini (raiz, filhos e ponderado), classificação de 3 flores e importância das variáveis.
* **Gráfico correspondente:** [graf_08_knn_curva_e_arvore_decisao_q08.png](../graficos_numerados/graf_08_knn_curva_e_arvore_decisao_q08.png) — *Curva de acurácia do k-NN e estrutura da árvore de decisão*

---

## Resposta completa e desenvolvimento

### Item (a) — $k=1$ no treino vs. validação e sensibilidade à escala
* Com **$k=1$**, cada ponto do treino é o seu próprio vizinho mais próximo (distância 0), gerando **1,000** no treino; porém, a fronteira fica recortada e sensível a ruído (*overfitting*), caindo para **0,900** na validação.
* O **k-NN** depende de distâncias geométricas entre variáveis, exigindo padronização para que nenhuma coluna domine a distância; já a **árvore de decisão** avalia limiares isolados em cada feature, sendo invariante a transformações monotônicas de escala.

### Item (b) — Cálculo do índice de Gini ($G = 1 - \sum p_i^2$)
* **Raiz (30 setosa, 30 versicolor, 30 virginica; total 90):**
  $$G_{	ext{raiz}} = 1 - 3 	imes \left(rac{30}{90}ight)^2 = 1 - 3 	imes rac{1}{9} = 1 - rac{1}{3} = rac{2}{3} pprox \mathbf{0,667}$$
* **Filho esquerdo (30 setosa, 0 versicolor, 0 virginica):**
  $$G_{	ext{esq}} = 1 - \left(1^2 + 0^2 + 0^2ight) = \mathbf{0,000}$$
* **Filho direito (0 setosa, 30 versicolor, 30 virginica; total 60):**
  $$G_{	ext{dir}} = 1 - \left(0^2 + 0,5^2 + 0,5^2ight) = 1 - 0,5 = \mathbf{0,500}$$
* **Gini ponderado:**
  $$G_{	ext{pond}} = rac{30}{90}(0,000) + rac{60}{90}(0,500) = rac{1}{3} pprox \mathbf{0,333}$$

### Item (c) — Previsão para as três flores
* **Flor X (`comp_petala=4,0`, `larg_petala=1,3`, `comp_sepala=5,6`):** > 2,45; `larg_petala <= 1,65`; `comp_petala <= 5,00` → **versicolor**.
* **Flor Y (`comp_petala=5,2`, `larg_petala=1,5`, `comp_sepala=6,5`):** > 2,45; `larg_petala <= 1,65`; `comp_petala > 5,00`; `comp_sepala > 6,15` → **virginica**.
* **Flor Z (`comp_petala=5,0`, `larg_petala=1,9`, `comp_sepala=6,0`):** > 2,45; `larg_petala > 1,65` → **virginica**.

### Item (d) — Leitura da importância das variáveis na árvore
As medidas da pétala concentram quase toda a redução de impureza (**`comp_petala` = 0,516** e **`larg_petala` = 0,468**, somando **0,984**), enquanto `comp_sepala` tem impacto residual (**0,016**) e `larg_sepala` não foi utilizada (**0,000**).

---

## Prévia visual do gráfico (Questão 08)

![Curva de acurácia do k-NN e estrutura da árvore de decisão](../graficos_numerados/graf_08_knn_curva_e_arvore_decisao_q08.png)

* **Arquivo de imagem:** `graf_08_knn_curva_e_arvore_decisao_q08.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
