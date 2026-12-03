# Questão 18 — Aula 18 — Boas práticas, reprodutibilidade, Git/GitHub e interpretabilidade

[← Anterior](README_questao_17.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_19.md)

## Prévia e escopo da questão
* **Referência:** Aula 18 — Boas práticas, reprodutibilidade, Git/GitHub e interpretabilidade
* **Síntese do enunciado:** Valores distintos com e sem semente, 6 arquivos da pasta de entrega, `.gitignore` e itens proibidos no GitHub, concordância/divergência entre importância de features e não causalidade, e métricas da matriz de confusão em 120 flores (40/38/37 acertos).
* **Gráfico correspondente:** [graf_18_importancia_e_recall_especies_q18.png](../graficos_numerados/graf_18_importancia_e_recall_especies_q18.png) — *Importância por permutação/impureza e recall por espécie na CV*

---

## Resposta completa e desenvolvimento

### Item (a) — Semente fixa e reprodutibilidade
* **Sem semente:** **2 valores distintos** (`0,933` e `0,900`) em 5 execuções.
* **Com semente `42`:** **1 valor único** (`0,933`) em todas as 5 execuções.
* Fixar `random_state` garante repetibilidade exata para auditoria, comparação justa e depuração.

### Item (b) — Seis arquivos da entrega, `.gitignore` e o que nunca enviar ao GitHub
* **Seis arquivos:** `README.md`, `requirements.txt`, notebook/script (`.ipynb`/`.py`), dados (`iris.csv`), modelo salvo (`.joblib`) e relatório/documentação complementar.
* **`.gitignore`:** Ambientes virtuais (`venv/`), cache (`__pycache__/`), checkpoints (`.ipynb_checkpoints/`) e artefatos locais temporários.
* **Nunca subir ao GitHub:** Dados pessoais/sensíveis (LGPD), senhas, tokens, chaves de API e credenciais.

### Item (c) — Importância de features (3 métodos) e não causalidade
As técnicas coincidem no topo (`larg_petala` e `comp_petala` mais relevantes), mas podem variar na ordem de variáveis secundárias (`comp_sepala` vs. `larg_sepala`) por medirem aspectos distintos (peso linear, redução de impureza ou queda por permutação) e sofrerem efeito de correlação. Importância estatística indica o que o modelo utiliza, não relação causal.

### Item (d) — Desempenho em 120 flores (40 setosa, 38 versicolor, 37 virginica; 115 acertos)
* **Acurácia global:** $rac{115}{120} pprox \mathbf{0,958}$ (95,8%).
* **Recall por espécie (40 flores cada):** `setosa` = $rac{40}{40} = \mathbf{1,000}$; `versicolor` = $rac{38}{40} = \mathbf{0,950}$; `virginica` = $rac{37}{40} = \mathbf{0,925}$.
* **Erros e conduta:** Os **5 erros** ocorrem entre `versicolor` e `virginica`; devem ser inspecionados como casos limítrofes e documentados sem alterar o modelo manualmente.

---

## Prévia visual do gráfico (Questão 18)

![Importância por permutação/impureza e recall por espécie na CV](../graficos_numerados/graf_18_importancia_e_recall_especies_q18.png)

* **Arquivo de imagem:** `graf_18_importancia_e_recall_especies_q18.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
