# Projeto Machine Learning Aplicado — Base Iris (CETAM · AV03)

Documentação estruturada por tópicos reunindo o contexto do projeto, dicionário e qualidade dos dados, preparação e modelagem supervisionada, validação e escolha de modelos, aprendizado não supervisionado e redução de dimensionalidade, resultados esperados da AV03, reprodutibilidade, limitações e ética, além do índice das 20 questões e 20 gráficos numerados.

---

## 1. Visão Geral e Canvas do Projeto

* **Instituição e componente:** CETAM — Técnico em Inteligência Artificial · *Machine Learning Aplicado* (60h).
* **Base de dados:** `iris.csv` com **150 flores** distribuídas igualmente entre **3 espécies** (*setosa*, *versicolor* e *virginica*, 50 amostras cada) e **4 variáveis físicas contínuas** em centímetros (`cm`), avaliadas com semente fixa (`SEED = 42`).
* **Frentes de modelagem:**
  * **Classificação multiclasse:** identificar a espécie da flor (*setosa*, *versicolor* ou *virginica*).
  * **Regressão:** estimar o comprimento da pétala (`comp_petala`) em centímetros.
  * **Análise não supervisionada:** descobrir grupos naturais (*clustering*) e reduzir dimensionalidade (PCA e t-SNE).
* **Metas e critérios de sucesso:**
  * **Baseline de classificação:** acurácia **0,333** e menor recall **0,000**; **meta:** acurácia **>= 0,93** e menor recall **>= 0,90** em cada espécie no conjunto de teste inédito (**30 flores**, 10 por espécie, aberto uma única vez).
  * **Baseline de regressão:** $R^2 = 0,000$; **meta:** $R^2 \ge 0,90$ no teste.

---

## 2. Dicionário de Dados, Exploração (EDA) e Qualidade

* **Variáveis de entrada (4 medidas em `cm`):**
  * `comp_sepala`: comprimento da sépala (`cm`)
  * `larg_sepala`: largura da sépala (`cm`)
  * `comp_petala`: comprimento da pétala (`cm`)
  * `larg_petala`: largura da pétala (`cm`)
* **Variável alvo:** `especie` (*setosa*, *versicolor*, *virginica*).
* **Separação e correlação:** `comp_petala` apresenta a maior separação relativa de *setosa* (diferença de **2,80 cm** em relação à média de *versicolor*, equivalente a **16,47 desvios-padrão** de *setosa*). A correlação elevada (~0,96) entre medidas não implica causalidade, pois a própria espécie atua como fator comum. A maior sobreposição ocorre entre *versicolor* e *virginica*.
* **Procedência e divergências:** Identificaram-se **2 linhas divergentes** (linhas 36 e 39 do CSV) em relação à cópia do `scikit-learn`, preservando-se os valores originais e registrando a divergência para rastreabilidade.
* **Outliers, duplicadas e faltantes:**
  * Em `larg_sepala` ($Q1 = 2,80\text{ cm}$, $Q3 = 3,30\text{ cm}$, $\text{IQR} = 0,50\text{ cm}$), os limites de Tukey ficam em **2,05 cm** e **4,05 cm** (valores como **2,0 cm** e **4,4 cm** são candidatos a *outlier* biológico, mantidos por coerência de domínio).
  * As **3 linhas duplicadas** são mantidas por representarem medições físicas plausíveis sem critério de descarte por erro.
  * Na simulação de dados ausentes, **12 células apagadas + 2 valores inválidos convertidos em `NaN`** totalizam **14 células ausentes**.
  * **Imputação (RMSE nas 14 células):** **k-NN (5 vizinhos)** obteve o menor erro (**0,211 cm**), seguido por **regressão iterativa** (**0,261 cm**), **média por espécie** (**0,322 cm**), **média da coluna** (**0,946 cm**) e **mediana da coluna** (**1,010 cm**), sempre ajustada apenas no treino para evitar vazamento.

---

## 3. Preparação, Divisão Estratificada e Pipelines

* **Divisão estratificada:** Mantém a proporção equilibrada das espécies entre treino (**90 flores**), validação (**30 flores**) e teste (**30 flores**).
* **Escalonamento e codificação:**
  * **Padronização (*z-score*):** centraliza em média 0 e desvio 1 (ex.: `comp_sepala = 6,7 cm` com média `5,837` e desvio `0,861` resulta em $z \approx \mathbf{1,002}$).
  * **Normalização *Min-Max*:** escala para `[0, 1]` (ex.: `comp_petala = 4,0 cm` entre `1,10` e `6,90` resulta em **0,500**).
  * **Codificação categórica:** `OneHotEncoder(drop='first')` gera **2 colunas** para 3 classes, evitando ordem numérica artificial (`0, 1, 2`).
* **Prevenção de vazamento:** Todo pré-processamento (`SimpleImputer`, escalonadores e codificadores) é encapsulado em `Pipeline` e `ColumnTransformer`, com `.fit()` restrito aos dados de treino/dobras de treino.

---

## 4. Modelos Supervisionados, Validação e Escolha Final

* **Regressão linear (`comp_petala`):** A reta simples ($\hat{y} = 1,0657 + 2,2450 \cdot \text{larg\_petala}$) prevê **3,3107 cm** para `larg_petala = 1,0 cm` e **5,5557 cm** para `2,0 cm`. Com variáveis adicionais e espécie, o MAE cai **59,6%** (de **0,431 cm** para **0,174 cm**), atingindo $R^2 = \mathbf{0,982}$ na validação (modelo 3) e $R^2 = \mathbf{0,970}$ no teste.
* **Regressão logística:** A função sigmoide mapeia $z = -2 \to \mathbf{0,119}$, $z = 0 \to \mathbf{0,500}$ e $z = 2 \to \mathbf{0,881}$ ($e^2 \approx 7,389$). O *odds ratio* de **17,107** em `larg_petala` (variáveis padronizadas) indica forte impacto na chance (*odds*) de *virginica*. A escolha do limiar de decisão equilibra precisão, recall e custos de erro (`FN` vs. `FP`).
* **k-NN, Árvore de Decisão, Random Forest e SVM:**
  * **k-NN:** $k=1$ ajusta perfeitamente o treino (**1,000**) mas cai na validação (**0,900**) por *overfitting*; exige escalonamento.
  * **Árvore de Decisão:** a raiz com 90 amostras (30 por espécie) tem Gini **0,667**; cortes puros em *setosa* (Gini **0,000**) e divisão em *versicolor*/*virginica* (Gini **0,500**) geram Gini ponderado **0,333**.
  * **Random Forest:** combina *bootstrap* (~1/3 das amostras fora do *bootstrap* / OOB) e seleção aleatória de atributos, reduzindo variância frente a árvores isoladas.
  * **SVM:** ajusta margem e penalização via $C$; kernels não lineares (como RBF) destacam-se em fronteiras curvas (ex.: *duas luas*), enquanto fronteiras quase lineares dispensam complexidade excessiva.
* **Critério de seleção (CV 5×3 e parcimônia):** Na validação cruzada repetida 5×3 (120 flores), o **SVM** liderou com **0,972 ± 0,026** (limite inferior de 1 desvio-padrão: **0,946**). A **Regressão Logística** obteve **0,958 ± 0,031** — dentro de 1 desvio-padrão do melhor — e foi escolhida pela simplicidade, transparência e parcimônia. No teste final (30 flores), o modelo atingiu acurácia **0,933** (IC 95% *bootstrap*: **0,83 a 1,00**) e menor recall **0,900**.

---

## 5. Aprendizado Não Supervisionado e Redução de Dimensionalidade

* **K-Means:** Usa `init='k-means++'` e múltiplos inícios (`n_init`) para evitar mínimos locais ruins (como inércias elevadas em inicializações aleatórias). Com $k=3$, obtém pureza **0,833** (125/150) e ARI próximo de **0,620**, mesmo quando a silhueta máxima ocorre em $k=2$ (**0,580**).
* **Agrupamento hierárquico e DBSCAN:** A ligação `single` pode apresentar silhueta elevada (**0,503**) por efeito de encadeamento/isolamento de ponto extremo (`100 / 49 / 1`). No **DBSCAN**, `eps = 0,3` gera excesso de ruído (**120/150**, 80%), enquanto `eps = 0,7` mantém o ruído em **5,33%** (**8/150**, <= 10%) com 2 grupos densos.
* **PCA e t-SNE:** No **PCA**, **PC1** (**72,77%**) e **PC2** (**23,03%**) somam **95,80%** da variância, e **3 componentes** atingem **99,48%** (>= 99%). Reduzir para 2 PCs reduz a acurácia em CV de **0,958** para **0,917**. O **t-SNE** (`perplexity = 20`, `trustworthiness = 0,990`) auxilia na visualização local, mas não deve ter distâncias entre grupos interpretadas literalmente nem substituir a inspeção visual. Em dimensões muito altas (ex.: 1.000D), a razão entre distâncias diminui drasticamente (maldição da dimensionalidade).

---

## 6. Resumo Consolidado dos Resultados Esperados (AV03)

| Dimensão / Problema | Baseline / Referência | Meta definida | Resultado esperado / obtido | Status |
| :- | - | - | - | :-: |
| **Classificação (Teste — 30 flores)** | Acurácia **0,333**; Recall **0,000** | Acurácia **>= 0,93**; Recall **>= 0,90** por espécie | **Acurácia 0,933** (IC 95% bootstrap: **0,83 a 1,00**); **Menor recall 0,900** | Atingida (margem estreita) |
| **Regressão `comp_petala` (Teste)** | $R^2 = 0,000$ (média) | $R^2 \ge 0,90$ | **Regressão Linear:** $R^2 = \mathbf{0,970}$ (validação modelo 3: $R^2 = 0,982$) | Atingida |
| **Seleção de modelo (CV 5×3)** | Comparação em 120 flores | Regra de 1 desvio-padrão (parcimônia) | **SVM (0,972 ± 0,026)** no topo; **Regressão Logística (0,958 ± 0,031)** escolhida (dentro de 0,946) | Concluída |
| **Agrupamento não supervisionado** | Sem rótulos no treino | Avaliar estrutura e aderência | **K-Means ($k=3$):** pureza **0,833** (125/150) e ARI ~ **0,620**; **DBSCAN (`eps=0,7`):** 2 grupos, ruído **5,33%** (8/150) | Concluída |
| **Redução de dimensionalidade** | 4 medidas padronizadas | Preservar variância e vizinhança | **PCA:** 3 componentes explicam **99,48%** (PC1 **72,77%** + PC2 **23,03%** = **95,80%**); **t-SNE:** `trustworthiness` **0,990** (`perplexity=20`) | Concluída |

---

## 7. Como Reproduzir

1. Clone o repositório:
   ```bash
   git clone https://github.com/SEU-USUARIO/projeto-ml-iris-cetam.git
   cd projeto-ml-iris-cetam
   ```

2. Crie e ative um ambiente virtual e instale as dependências:
   ```bash
   python -m venv venv
   source venv/bin/activate  # Linux/Mac
   venv\Scripts\activate     # Windows
   pip install -r requirements.txt
   ```

3. Execute o pipeline completo via terminal:
   ```bash
   python src/treinamento.py
   ```
   Ou abra `notebooks/Atividade_03_machine_learning.ipynb` no Jupyter / Google Colab e execute todas as células em ordem (`SEED = 42`).

---

## 8. Limitações e Ética

* **Tamanho da amostra:** Com 150 flores (90 treino, 30 validação, 30 teste), cada erro no conjunto de teste representa **3,33 pontos percentuais** na acurácia, gerando intervalos de confiança amplos e margem estreita em torno das metas.
* **Uso responsável:** O cenário de aplicação em campo é estritamente didático; o modelo não deve ser generalizado para outras espécies botânicas sem nova coleta e validação por especialistas, e previsões com baixa confiança devem contar com revisão humana.
* **Boas práticas e privacidade:** Manter `random_state` fixo (`42`) para reprodutibilidade, usar `.gitignore` para ambientes/caches e nunca versionar dados pessoais/sensíveis ou credenciais.

---

## 9. Estrutura de Pastas, Questões (01 a 20) e Gráficos Numerados

* **Apresentação AV03 do aluno:** [`apresentacao_av03_aluno/README.md`](./apresentacao_av03_aluno/README.md) — tabela consolidada de resultados esperados e roteiro de 10 minutos.
* **Galeria de gráficos numerados (01 a 20):** [`graficos_numerados/README.md`](./graficos_numerados/README.md) — 20 imagens (`graf_01_...png` a `graf_20_...png`) vinculadas às questões.
* **Arquivos e links:** [`arquivos_e_links/README.md`](./arquivos_e_links/README.md) — `iris.csv`, script de referência e links úteis.
* **Questões individuais (`questoes_01_a_20/`):**
  * [Q01](./questoes_01_a_20/README_questao_01.md) · [Q02](./questoes_01_a_20/README_questao_02.md) · [Q03](./questoes_01_a_20/README_questao_03.md) · [Q04](./questoes_01_a_20/README_questao_04.md) · [Q05](./questoes_01_a_20/README_questao_05.md)
  * [Q06](./questoes_01_a_20/README_questao_06.md) · [Q07](./questoes_01_a_20/README_questao_07.md) · [Q08](./questoes_01_a_20/README_questao_08.md) · [Q09](./questoes_01_a_20/README_questao_09.md) · [Q10](./questoes_01_a_20/README_questao_10.md)
  * [Q11](./questoes_01_a_20/README_questao_11.md) · [Q12](./questoes_01_a_20/README_questao_12.md) · [Q13](./questoes_01_a_20/README_questao_13.md) · [Q14](./questoes_01_a_20/README_questao_14.md) · [Q15](./questoes_01_a_20/README_questao_15.md)
  * [Q16](./questoes_01_a_20/README_questao_16.md) · [Q17](./questoes_01_a_20/README_questao_17.md) · [Q18](./questoes_01_a_20/README_questao_18.md) · [Q19](./questoes_01_a_20/README_questao_19.md) · [Q20](./questoes_01_a_20/README_questao_20.md)