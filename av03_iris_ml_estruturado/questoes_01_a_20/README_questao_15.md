# Questão 15 — Aula 15 — K-Means II: escolha de k, interpretação e rótulos

[← Anterior](README_questao_14.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_16.md)

## Prévia e escopo da questão
* **Referência:** Aula 15 — K-Means II: escolha de k, interpretação e rótulos
* **Síntese do enunciado:** Escolha de $k=3$ apesar de silhueta máxima em $k=2$ (0,580), cálculo da pureza (G1: 50 setosa, G2: 39 versicolor, G3: 36 virginica), queda de inércia de $k=2 	o 3$ e $k=3 	o 4$, e efeito de padronizar em unidades iguais (cm).
* **Gráfico correspondente:** [graf_15_escolha_k_cotovelo_silhueta_q15.png](../graficos_numerados/graf_15_escolha_k_cotovelo_silhueta_q15.png) — *Curvas de inércia (cotovelo) e silhueta para k de 2 a 8*

---

## Resposta completa e desenvolvimento

### Item (a) — Silhueta máxima em $k=2$ (0,580) vs. escolha de $k=3$
A silhueta favorece **$k=2$** (**0,580**) porque `setosa` é bem separada enquanto `versicolor` e `virginica` se sobrepõem. Escolheu-se **$k=3$** por critério de **domínio** (3 espécies conhecidas) e pela queda acentuada no cotovelo até $k=3$.

### Item (b) — Cálculo da pureza dos 3 grupos (150 flores)
$$	ext{Pureza} = rac{50 + 39 + 36}{150} = rac{125}{150} pprox \mathbf{0,833}	ext{ (83,3\%)}$$

### Item (c) — Queda de inércia e limitação de usar a inércia sozinha
* $k=2$ (**223,732**) para $k=3$ (**140,966**): queda de **82,766**.
* $k=3$ (**140,966**) para $k=4$ (**114,618**): queda de **26,348**.
* Isoladamente, a inércia sempre cai ao aumentar *k* (chegando a 0 quando $k=n$), não indicando sozinha o ponto de parada ideal.

### Item (d) — Por que padronizar em cm reduziu o ARI neste caso
Padronizar equipara o peso de `larg_sepala` (que tem maior sobreposição/ruído entre espécies) ao das variáveis de pétala (mais discriminantes), podendo reduzir o alinhamento com as espécies em agrupamento não supervisionado.

---

## Prévia visual do gráfico (Questão 15)

![Curvas de inércia (cotovelo) e silhueta para k de 2 a 8](../graficos_numerados/graf_15_escolha_k_cotovelo_silhueta_q15.png)

* **Arquivo de imagem:** `graf_15_escolha_k_cotovelo_silhueta_q15.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
