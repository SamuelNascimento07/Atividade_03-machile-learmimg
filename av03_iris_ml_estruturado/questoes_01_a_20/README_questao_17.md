# Questão 17 — Aula 17 — Redução de dimensionalidade: PCA e t-SNE

[← Anterior](README_questao_16.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_18.md)

## Prévia e escopo da questão
* **Referência:** Aula 17 — Redução de dimensionalidade: PCA e t-SNE
* **Síntese do enunciado:** Componentes necessários para >= 99% de variância e perda ao resumir em 2 PCs (acurácia 0,958 → 0,917), interpretação das cargas de PC1 e PC2, cuidados com t-SNE e avaliação de `perplexity=20`, e maldição da dimensionalidade.
* **Gráfico correspondente:** [graf_17_pca_variancia_e_projecao_q17.png](../graficos_numerados/graf_17_pca_variancia_e_projecao_q17.png) — *Variância explicada do PCA e projeção bidimensional PC1 vs. PC2*

---

## Resposta completa e desenvolvimento

### Item (a) — Componentes para >= 99% de variância e perda em 2 componentes
* São necessários **3 componentes** (acumulam **99,48%** da variância; 2 componentes acumulam **95,80%**).
* Resumir em **2 componentes** descarta **4,20%** da variância e reduz a acurácia da regressão logística em validação cruzada de **0,958** para **0,917**.

### Item (b) — Interpretação das cargas de PC1 e PC2
* **PC1 (72,77%):** Cargas positivas fortes em `comp_petala` (**0,581**), `larg_petala` (**0,566**) e `comp_sepala` (**0,522**) e negativa fraca em `larg_sepala` (**-0,263**) → eixo principal de **tamanho/alongamento geral** (especialmente das pétalas).
* **PC2 (23,03%):** Carga positiva elevada em `larg_sepala` (**0,926**) e moderada em `comp_sepala` (**0,372**), com cargas próximas de zero nas pétalas → eixo associado à **largura/robustez da sépala**.

### Item (c) — Três cuidados com o t-SNE e limite de `trustworthiness`
* **Cuidados:** (1) não interpretar distâncias entre clusters nem tamanhos visuais no mapa; (2) sensibilidade à semente e à `perplexity`; (3) uso voltado à visualização (não como transformador direto para modelos preditivos).
* **Apenas `trustworthiness` basta?** Não; `0,990` em `perplexity=20` deve ser acompanhado da inspeção visual em diferentes `perplexity` e sementes.

### Item (d) — Maldição da dimensionalidade e impacto em algoritmos baseados em distância
Em dimensões elevadas (ex.: 1.000 dimensões), pontos ficam esparsos e a diferença relativa entre maior e menor distância diminui drasticamente (razão caindo de **289,739** para **0,158**), prejudicando métodos baseados em distância como **k-NN** e **K-Means**.

---

## Prévia visual do gráfico (Questão 17)

![Variância explicada do PCA e projeção bidimensional PC1 vs. PC2](../graficos_numerados/graf_17_pca_variancia_e_projecao_q17.png)

* **Arquivo de imagem:** `graf_17_pca_variancia_e_projecao_q17.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
