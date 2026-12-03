<div align="center">

# 🌸 Machine Learning Aplicado — Base Iris

### CETAM · Técnico em Inteligência Artificial · AV03

![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?logo=python&logoColor=white)
![scikit-learn](https://img.shields.io/badge/scikit--learn-ML-F7931E?logo=scikitlearn&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-F37626?logo=jupyter&logoColor=white)
![SEED](https://img.shields.io/badge/SEED-42-2ea44f)
![Status](https://img.shields.io/badge/status-concluído-brightgreen)

**Classificação · Regressão · Clustering · PCA · t-SNE**

[📊 Resultados](#-6-resultados-consolidados-av03) ·
[⚙️ Como reproduzir](#️-7-como-reproduzir) ·
[📚 Questões](#-9-estrutura-de-pastas-questões-e-gráficos)

</div>

---

## 📑 Índice

| # | Tópico |
|---|---|
| 1 | [Visão geral](#-1-visão-geral) |
| 2 | [Dados, EDA e qualidade](#-2-dados-eda-e-qualidade) |
| 3 | [Preparação e pipelines](#-3-preparação-e-pipelines) |
| 4 | [Modelos supervisionados](#-4-modelos-supervisionados) |
| 5 | [Não supervisionado e dimensionalidade](#-5-aprendizado-não-supervisionado) |
| 6 | [Resultados consolidados](#-6-resultados-consolidados-av03) |
| 7 | [Como reproduzir](#️-7-como-reproduzir) |
| 8 | [Limitações e ética](#️-8-limitações-e-ética) |
| 9 | [Estrutura, questões e gráficos](#-9-estrutura-de-pastas-questões-e-gráficos) |

---

## 🎯 1. Visão geral

| Item | Descrição |
|---|---|
| **Instituição** | CETAM — Técnico em Inteligência Artificial |
| **Componente** | Machine Learning Aplicado (60h) |
| **Base de dados** | `iris.csv` — 150 flores, 3 espécies (setosa, versicolor, virginica), 50 amostras cada |
| **Variáveis** | 4 medidas contínuas em centímetros |
| **Reprodutibilidade** | `SEED = 42` |

### Frentes de modelagem

| Frente | Objetivo |
|---|---|
| 🌼 Classificação multiclasse | Identificar a espécie da flor |
| 📏 Regressão | Estimar `comp_petala` (cm) |
| 🔍 Não supervisionado | Descobrir grupos (clustering) e reduzir dimensionalidade (PCA e t-SNE) |

### Metas de sucesso

| Problema | Baseline | Meta (teste: 30 flores, 10 por espécie, aberto uma única vez) |
|---|---|---|
| Classificação | Acurácia 0,333 · menor recall 0,000 | Acurácia ≥ 0,93 · menor recall ≥ 0,90 por espécie |
| Regressão | $R^2 = 0{,}000$ | $R^2 \ge 0{,}90$ |

---

## 🗂️ 2. Dados, EDA e qualidade

### Dicionário de dados

| Variável | Descrição | Tipo | Unidade |
|---|---|---|---|
| `comp_sepala` | Comprimento da sépala | Numérica | cm |
| `larg_sepala` | Largura da sépala | Numérica | cm |
| `comp_petala` | Comprimento da pétala | Numérica | cm |
| `larg_petala` | Largura da pétala | Numérica | cm |
| `especie` | **Alvo**: setosa, versicolor, virginica | Categórica | — |

### Principais achados

- **Separação:** `comp_petala` separa melhor a setosa. A diferença para a média de versicolor é de 2,80 cm, ou 16,47 desvios-padrão de setosa.
- **Correlação:** o valor alto (~0,96) entre medidas não implica causalidade, porque a espécie é um fator comum.
- **Sobreposição:** ocorre principalmente entre versicolor e virginica.
- **Procedência:** 2 linhas (36 e 39 do CSV) divergem da cópia do scikit-learn. Os valores originais foram preservados e a divergência foi registrada.

### Outliers, duplicadas e faltantes

| Tema | Tratamento |
|---|---|
| **Outliers** | `larg_sepala`: Q1 = 2,80 · Q3 = 3,30 · IQR = 0,50. Limites de Tukey: 2,05 e 4,05 cm. Valores como 2,0 e 4,4 cm foram mantidos (outliers biológicos plausíveis). |
| **Duplicadas** | 3 linhas mantidas, pois são medições físicas plausíveis. |
| **Ausentes (simulação)** | 12 células apagadas + 2 inválidas → NaN, total de 14. |

<details>
<summary><b>📉 Comparação de métodos de imputação (RMSE nas 14 células)</b></summary>

<br>

| Posição | Método | RMSE (cm) |
|:---:|---|:---:|
| 🥇 | k-NN (5 vizinhos) | **0,211** |
| 🥈 | Regressão iterativa | 0,261 |
| 🥉 | Média por espécie | 0,322 |
| 4 | Média da coluna | 0,946 |
| 5 | Mediana da coluna | 1,010 |

> A imputação é ajustada apenas no treino, para evitar vazamento de dados.

</details>

---

## 🧪 3. Preparação e pipelines

| Etapa | Descrição | Exemplo |
|---|---|---|
| **Divisão estratificada** | Mantém a proporção das espécies | Treino 90 · Validação 30 · Teste 30 |
| **Padronização (z-score)** | Média 0 e desvio 1 | `comp_sepala` = 6,7 cm (média 5,837; dp 0,861) → $z \approx 1{,}002$ |
| **Min-Max** | Escala para [0, 1] | `comp_petala` = 4,0 cm (de 1,10 a 6,90) → 0,500 |
| **One-Hot** | `OneHotEncoder(drop='first')`: 2 colunas para 3 classes | Evita ordem artificial 0, 1, 2 |
| **Anti-vazamento** | `Pipeline` + `ColumnTransformer` com `.fit()` só no treino | `SimpleImputer`, escalonadores, codificadores |

---

## 🤖 4. Modelos supervisionados

### Regressão linear (`comp_petala`)

- **Reta simples:** $\hat{y} = 1{,}0657 + 2{,}2450 \cdot \text{larg\_petala}$. Ela prevê 3,3107 cm para 1,0 cm e 5,5557 cm para 2,0 cm.
- **Modelo completo:** com variáveis adicionais e espécie, o MAE cai 59,6% (de 0,431 para 0,174 cm).
- **Desempenho:** $R^2 = 0{,}982$ na validação (modelo 3) e $R^2 = 0{,}970$ no teste.

### Regressão logística

- **Sigmoide:** $z=-2 \to 0{,}119$ · $z=0 \to 0{,}500$ · $z=2 \to 0{,}881$ ($e^2 \approx 7{,}389$).
- **Odds ratio:** 17,107 em `larg_petala` (padronizada), indicando forte impacto na chance de virginica.
- **Limiar de decisão:** equilibra precisão, recall e custos de erro (FN vs. FP).

### Comparação de algoritmos

| Algoritmo | Ponto-chave |
|---|---|
| **k-NN** | Com $k=1$, treino = 1,000 e validação = 0,900 (overfitting). Exige escalonamento. |
| **Árvore de Decisão** | Raiz com 90 amostras e Gini 0,667. Corte puro em setosa (0,000) e divisão versicolor/virginica (0,500). Gini ponderado: 0,333. |
| **Random Forest** | Bootstrap (~1/3 OOB) e seleção aleatória de atributos, o que reduz a variância. |
| **SVM** | Margem e penalização via $C$. O kernel RBF ajuda em fronteiras curvas. Fronteiras quase lineares dispensam complexidade. |

### 🏆 Seleção final (CV repetida 5×3, 120 flores)

| Modelo | Acurácia (média ± dp) | Observação |
|---|:---:|---|
| SVM | 0,972 ± 0,026 | Melhor média (limite inferior de 1 dp: 0,946) |
| **Regressão Logística** | **0,958 ± 0,031** | ✅ Escolhida: dentro de 1 dp, mais simples e transparente |

**Teste final (30 flores):** acurácia **0,933** (IC 95% bootstrap: 0,83 a 1,00) e menor recall **0,900**.

---

## 🔍 5. Aprendizado não supervisionado

### Clustering

| Técnica | Resultado |
|---|---|
| **K-Means** | `k-means++` com múltiplos `n_init`. Com $k=3$: pureza 0,833 (125/150) e ARI ≈ 0,620. A silhueta máxima ocorre em $k=2$ (0,580). |
| **Hierárquico (single)** | Silhueta de 0,503, inflada por encadeamento e isolamento de um ponto extremo (100 / 49 / 1). |
| **DBSCAN eps = 0,3** | Ruído excessivo: 120/150 (80%). |
| **DBSCAN eps = 0,7** | Ruído de 5,33% (8/150, ≤ 10%) com 2 grupos densos. |

### Redução de dimensionalidade

| Técnica | Resultado |
|---|---|
| **PCA** | PC1 = 72,77% · PC2 = 23,03% → 95,80%. Com 3 componentes: 99,48% (≥ 99%). |
| **Impacto do PCA** | Com 2 PCs, a acurácia em CV cai de 0,958 para 0,917. |
| **t-SNE** | Perplexity = 20 · trustworthiness = 0,990. Bom para visualização local. |
| **Cuidado** | Distâncias entre grupos no t-SNE não devem ser interpretadas literalmente. |
| **Maldição da dimensionalidade** | Em dimensões muito altas (ex.: 1.000D), a razão entre distâncias diminui drasticamente. |

---

## 📊 6. Resultados consolidados (AV03)

| Dimensão | Baseline | Meta | Resultado | Status |
|---|---|---|---|:---:|
| **Classificação** (teste, 30 flores) | Acc 0,333 · recall 0,000 | Acc ≥ 0,93 · recall ≥ 0,90 | Acc 0,933 (IC 95%: 0,83–1,00) · recall 0,900 | ✅ Atingida (margem estreita) |
| **Regressão** `comp_petala` (teste) | $R^2 = 0{,}000$ | $R^2 \ge 0{,}90$ | $R^2 = 0{,}970$ (validação: 0,982) | ✅ Atingida |
| **Seleção de modelo** (CV 5×3) | Comparação em 120 flores | Regra de 1 dp | SVM 0,972 ± 0,026 no topo · Reg. Logística 0,958 ± 0,031 escolhida | ✅ Concluída |
| **Agrupamento** | Sem rótulos no treino | Avaliar estrutura | K-Means ($k=3$): pureza 0,833 · ARI ~0,620 · DBSCAN (0,7): 2 grupos, ruído 5,33% | ✅ Concluída |
| **Redução de dimensionalidade** | 4 medidas padronizadas | Preservar variância e vizinhança | PCA 3 comp. = 99,48% · t-SNE trustworthiness 0,990 | ✅ Concluída |

---

## ⚙️ 7. Como reproduzir

**1️⃣ Clone o repositório**

```bash
git clone [https://github.com/SEU-USUARIO/projeto-ml-iris-cetam.git](https://github.com/SEU-USUARIO/projeto-ml-iris-cetam.git)
cd projeto-ml-iris-cetam
```

**2️⃣ Crie o ambiente virtual e instale as dependências**

```bash
python -m venv venv
source venv/bin/activate   # Linux/Mac
venv\Scripts\activate      # Windows
pip install -r requirements.txt
```

**3️⃣ Execute o pipeline**

```bash
python src/treinamento.py
```

**Alternativa:** abra `notebooks/Atividade_03_machine_learning.ipynb` no Jupyter ou Google Colab e execute todas as células em ordem (`SEED = 42`).

---

## ⚖️ 8. Limitações e ética

| Tema | Detalhe |
|---|---|
| 📉 **Tamanho da amostra** | Com 150 flores (90/30/30), cada erro no teste vale 3,33 p.p. de acurácia. Os intervalos de confiança ficam amplos e a margem em torno das metas é estreita. |
| 🎓 **Uso responsável** | Uso estritamente didático. Não generalizar para outras espécies sem nova coleta e validação por especialistas. Previsões de baixa confiança exigem revisão humana. |
| 🔒 **Boas práticas** | `random_state` fixo (42), `.gitignore` para ambientes e caches, e nunca versionar dados pessoais ou credenciais. |

---

## 📚 9. Estrutura de pastas, questões e gráficos

```text
projeto-ml-iris-cetam/
├── apresentacao_av03_aluno/
│   └── README.md
├── arquivos_e_links/
│   └── README.md
├── graficos_numerados/
│   └── README.md          # graf_01_...png a graf_20_...png
├── notebooks/
│   └── Atividade_03_machine_learning.ipynb
├── questoes_01_a_20/
│   └── README_questao_01.md ... README_questao_20.md
├── src/
│   └── treinamento.py
├── requirements.txt
└── README.md
```

### Atalhos

| Seção | Conteúdo |
|---|---|
| 🎤 [Apresentação AV03](apresentacao_av03_aluno/README.md) | Tabela de resultados e roteiro de 10 minutos |
| 🖼️ [Galeria de gráficos (01–20)](graficos_numerados/README.md) | 20 imagens vinculadas às questões |
| 🔗 [Arquivos e links](arquivos_e_links/README.md) | `iris.csv`, script de referência e links úteis |

### Questões individuais

| | | | | |
|:---:|:---:|:---:|:---:|:---:|
| [Q01](questoes_01_a_20/README_questao_01.md) | [Q02](questoes_01_a_20/README_questao_02.md) | [Q03](questoes_01_a_20/README_questao_03.md) | [Q04](questoes_01_a_20/README_questao_04.md) | [Q05](questoes_01_a_20/README_questao_05.md) |
| [Q06](questoes_01_a_20/README_questao_06.md) | [Q07](questoes_01_a_20/README_questao_07.md) | [Q08](questoes_01_a_20/README_questao_08.md) | [Q09](questoes_01_a_20/README_questao_09.md) | [Q10](questoes_01_a_20/README_questao_10.md) |
| [Q11](questoes_01_a_20/README_questao_11.md) | [Q12](questoes_01_a_20/README_questao_12.md) | [Q13](questoes_01_a_20/README_questao_13.md) | [Q14](questoes_01_a_20/README_questao_14.md) | [Q15](questoes_01_a_20/README_questao_15.md) |
| [Q16](questoes_01_a_20/README_questao_16.md) | [Q17](questoes_01_a_20/README_questao_17.md) | [Q18](questoes_01_a_20/README_questao_18.md) | [Q19](questoes_01_a_20/README_questao_19.md) | [Q20](questoes_01_a_20/README_questao_20.md) |

---

<div align="center">

👤 **Seu Nome** · [GitHub](https://github.com/SEU-USUARIO)

⭐ Se este projeto ajudou, deixe uma estrela no repositório.

</div>
