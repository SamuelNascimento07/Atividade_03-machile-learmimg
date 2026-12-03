# Questão 02 — Aula 02 — Canvas de projeto, vazamento de dados e critérios de sucesso

[← Anterior](README_questao_01.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_03.md)

## Prévia e escopo da questão
* **Referência:** Aula 02 — Canvas de projeto, vazamento de dados e critérios de sucesso
* **Síntese do enunciado:** Análise de `codigo_etiqueta` (acurácia 0,980 vs. 0,767), identificação de vazamento em features candidatas, cálculo de erros máximos permitidos em 30 flores de teste (meta acurácia >= 0,93 e recall >= 0,90) e reescrita do critério de sucesso no formato do Canvas.
* **Gráfico correspondente:** [graf_02_vazamento_e_metas_canvas_q02.png](../graficos_numerados/graf_02_vazamento_e_metas_canvas_q02.png) — *Comparação de vazamento de dados e metas do Canvas de ML*

---

## Resposta completa e desenvolvimento

### Item (a) — Por que `codigo_etiqueta` não serve e qual pergunta de verificação usar
Apesar de elevar a acurácia em validação cruzada de **0,767** para **0,980**, a coluna `codigo_etiqueta` é artificial e gerada/atribuída **após** a identificação da espécie no herbário. Em campo, quando uma flor nova é coletada, esse código ainda não existe. A pergunta de verificação sugerida é: *"Essa informação (feature) estará disponível no momento em que a previsão será feita na prática?"*

### Item (b) — Análise de vazamento nas features candidatas
* **(A) `larg_petala`:** **Não é vazamento** — medida física legítima coletada na flor antes da classificação.
* **(B) `especie_confirmada_pelo_botanico`:** **É vazamento** — revela diretamente o alvo/diagnóstico que só existe após a inspeção do especialista.
* **(C) `comp_sepala`:** **Não é vazamento** — medida física legítima disponível no momento da medição.

### Item (c) — Máximo de erros permitidos no teste (30 flores; 10 por espécie)
* **Acurácia >= 0,93:** `30 * 0,93 = 27,9` → exige no mínimo **28 acertos**, permitindo no máximo **2 erros no total** (28/30 = 0,933).
* **Recall >= 0,90 por espécie:** `10 * 0,90 = 9,0` → exige no mínimo **9 acertos por espécie**, permitindo no máximo **1 erro por espécie** (9/10 = 0,900).

### Item (d) — Critério de sucesso mensurável no formato do Canvas
* **Métrica:** Acurácia global e menor recall por espécie (classificação); $R^2$ (regressão).
* **Baseline:** Acurácia **0,333** (prever sempre a mesma espécie) e menor recall **0,000**; na regressão, $R^2 = 0,000$ (prever sempre a média).
* **Meta:** Acurácia **>= 0,93**, menor recall **>= 0,90** em cada espécie e $R^2 \ge 0,90$.
* **Conjunto de avaliação:** Conjunto de **teste** inédito com **30 flores** (10 por espécie), aberto uma única vez.

---

## Prévia visual do gráfico (Questão 02)

![Comparação de vazamento de dados e metas do Canvas de ML](../graficos_numerados/graf_02_vazamento_e_metas_canvas_q02.png)

* **Arquivo de imagem:** `graf_02_vazamento_e_metas_canvas_q02.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
