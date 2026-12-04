# Questão 14 — Aula 14 — Aprendizado não supervisionado I: K-Means

[← Anterior](README_questao_13.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_15.md)

## Prévia e escopo da questão
* **Referência:** Aula 14 — Aprendizado não supervisionado I: K-Means
* **Síntese do enunciado:** Passos do K-Means, significado da inércia e necessidade de padronização, sensibilidade à inicialização aleatória (inércia até 192,037) vs. `k-means++`, e papel do ARI usando a espécie apenas ao final.
* **Gráfico correspondente:** [graf_14_kmeans_convergencia_e_inicializacao_q14.png](../graficos_numerados/graf_14_kmeans_convergencia_e_inicializacao_q14.png) — *Convergência do K-Means em 2D e amplitude de inércia por inicialização*

---

## Resposta completa e desenvolvimento

### Item (a) — Os 4 passos do K-Means
1. **Inicializar** *k* centroides iniciais.
2. **Atribuir** cada ponto ao centroide mais próximo.
3. **Recalcular** cada centroide como a média dos pontos atribuídos ao grupo.
4. **Repetir** os passos 2 e 3 até a convergência (centroides estabilizarem ou atingir `max_iter`).

### Item (b) — Inércia e necessidade de padronização
* **Inércia:** Soma das distâncias euclidianas ao quadrado de cada ponto até o centroide do seu cluster (mede compacidade interna).
* **Padronização:** Evita que variáveis com maior escala numérica dominem o cálculo de distância euclidiana.

### Item (c) — Inicialização aleatória (inércia máxima 192,037) e regra prática
Com uma única tentativa aleatória (`n_init=1`, `init='random'`), o algoritmo pode cair em mínimos locais ruins (inércia chegando a **192,037**). A regra prática é usar **`init='k-means++'`** com **`n_init >= 10`** e semente fixa.

### Item (d) — ARI e uso da espécie apenas na conferência final
* **ARI (*Adjusted Rand Index*):** Mede similaridade entre partições descontando o acaso (**1** = idêntico aos rótulos; **0** = nível aleatório).
* A espécie é usada **apenas ao final** para conferir a aderência, pois o agrupamento não supervisionado não utiliza rótulos durante a formação dos grupos.

---

## Prévia visual do gráfico (Questão 14)

![Convergência do K-Means em 2D e amplitude de inércia por inicialização](../graficos_numerados/graf_14_kmeans_convergencia_e_inicializacao_q14.png)

* **Arquivo de imagem:** `graf_14_kmeans_convergencia_e_inicializacao_q14.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
