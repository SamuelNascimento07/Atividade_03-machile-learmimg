# Questão 01 — Aula 01 — Programação tradicional × aprendizado de máquina

[← Anterior](../README.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_02.md)

## Prévia e escopo da questão
* **Referência:** Aula 01 — Programação tradicional × aprendizado de máquina
* **Síntese do enunciado:** Classificação dos tipos de problema de ML, comparação entre regra escrita à mão e árvore de decisão na metade B, aplicação das regras de corte em `comp_petala` (1,8 cm; 4,6 cm; 5,3 cm) e necessidade de avaliar em dados inéditos.
* **Gráfico correspondente:** [graf_01_visao_geral_especies_e_cortes_q01.png](../graficos_numerados/graf_01_visao_geral_especies_e_cortes_q01.png) — *Distribuição das espécies e limiares comp_petala (2,70 cm e 4,95 cm)*

---

## Resposta completa e desenvolvimento

### Item (a) — Classificação dos tipos de problema
* **(i) Qual é a espécie desta flor?** → **Classificação** (aprendizado supervisionado com alvo categórico discreto em 3 espécies).
* **(ii) Qual é o comprimento da pétala?** → **Regressão** (aprendizado supervisionado com alvo numérico contínuo em cm).
* **(iii) Existem grupos naturais de flores?** → **Agrupamento (*clustering*)** (aprendizado não supervisionado para identificar segmentos sem usar rótulos).
* **(iv) Como resumir 4 medidas em 2 para desenhar um gráfico?** → **Redução de dimensionalidade** (aprendizado não supervisionado que resume variáveis em menos eixos preservando estrutura).

### Item (b) — Por que não se pode concluir que a regra manual é melhor?
A regra manual obteve **0,960** na metade B e a árvore obteve **0,907**, mas houve **vazamento sutil de dados (*data leakage*)**: a pessoa observou gráficos da base completa antes de definir os limites, conhecendo previamente o comportamento da metade B. Já a árvore aprendeu exclusivamente na metade A, oferecendo uma avaliação honesta de generalização. Além disso, regras manuais não escalam bem quando há muitas dimensões ou relações complexas.

### Item (c) — Aplicação das regras da árvore (`comp_petala`)
* **1,8 cm:** `1,8 <= 2,70` → **setosa**.
* **4,6 cm:** `2,70 < 4,6 <= 4,95` → **versicolor**.
* **5,3 cm:** `5,3 > 4,95` → **virginica**.

### Item (d) — Avaliação em dados não usados para criar a regra (em uma frase)
Avaliar em dados inéditos é indispensável para verificar se o modelo realmente generaliza para novos exemplos em vez de apenas memorizar os dados usados na sua construção.

---

## Prévia visual do gráfico (Questão 01)

![Distribuição das espécies e limiares comp_petala (2,70 cm e 4,95 cm)](../graficos_numerados/graf_01_visao_geral_especies_e_cortes_q01.png)

* **Arquivo de imagem:** `graf_01_visao_geral_especies_e_cortes_q01.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
