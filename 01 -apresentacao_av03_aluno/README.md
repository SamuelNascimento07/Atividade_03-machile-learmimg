# Apresentação da Avaliação AV03 (Aluno) — Resultados Esperados e Roteiro

[← Voltar ao README Principal](../README.md) | [Galeria de Gráficos](../graficos_numerados/README.md) | [Questões 01–20](../questoes_01_a_20/README_questao_01.md)

## Identificação do projeto e avaliação
* **Componente:** Machine Learning Aplicado — 60h (CETAM — Técnico em Inteligência Artificial)
* **Base de estudo:** `iris.csv` (150 flores; 50 por espécie: *setosa*, *versicolor*, *virginica*; 4 medidas em cm; `SEED = 42`)
* **Avaliação:** AV03 — 20 questões (10 pontos cada = 200 pontos totais; nota em escala de 0 a 10)

---

## Síntese executiva dos resultados esperados

| Dimensão / Problema | Baseline / Referência | Meta definida | Resultado esperado / obtido | Status |
| :- | - | - | - | :-: |
| **Classificação (Teste — 30 flores)** | Acurácia **0,333**; Recall **0,000** | Acurácia **>= 0,93**; Recall **>= 0,90** por espécie | **Acurácia 0,933** (IC 95% bootstrap: **0,83 a 1,00**); **Menor recall 0,900** | Atingida (margem estreita) |
| **Regressão `comp_petala` (Teste)** | $R^2 = 0,000$ (média) | $R^2 \ge 0,90$ | **Regressão Linear:** $R^2 = \mathbf{0,970}$ (MAE ~ **0,17–0,18 cm** na validação modelo 3: $R^2 = 0,982$) | Atingida |
| **Seleção de modelo (CV 5×3)** | Comparação em 120 flores | Regra de 1 desvio-padrão (parcimônia) | **SVM (0,972 ± 0,026)** no topo; **Regressão Logística (0,958 ± 0,031)** escolhida (dentro de 0,946) | Concluída |
| **Agrupamento não supervisionado** | Sem rótulos no treino | Avaliar estrutura e aderência | **K-Means ($k=3$):** pureza **0,833** (125/150) e ARI ~ **0,620**; **DBSCAN (`eps=0,7`):** 2 grupos, ruído **5,33%** (8/150) | Concluída |
| **Redução de dimensionalidade** | 4 medidas padronizadas | Preservar variância e vizinhança | **PCA:** 3 componentes explicam **99,48%** (PC1 **72,77%** + PC2 **23,03%** = **95,80%**); **t-SNE:** `trustworthiness` **0,990** (`perplexity=20`) | Concluída |

---

## Tabela completa de resultados esperados por questão (01 a 20)

| Questão | Tema / Aula | Principais cálculos e resultados esperados | Link direto |
| :-: | - | - | - |
| **Q01** | Tipos de problema & regras | (i) Classificação, (ii) Regressão, (iii) Agrupamento, (iv) Redução; regra manual teve vazamento; 1,8→setosa, 4,6→versicolor, 5,3→virginica | [README_questao_01.md](../questoes_01_a_20/README_questao_01.md) |
| **Q02** | Canvas & vazamento | `codigo_etiqueta` eleva acurácia de 0,767→0,980 (vazamento); max 2 erros no total e 1 erro por espécie em 30 flores | [README_questao_02.md](../questoes_01_a_20/README_questao_02.md) |
| **Q03** | EDA & correlação | `comp_petala` separa `setosa` por 2,80 cm (~16,5 DP); correlação 0,96 não é causalidade; 2 linhas divergentes (36 e 39); sobreposição versicolor/virginica | [README_questao_03.md](../questoes_01_a_20/README_questao_03.md) |
| **Q04** | Qualidade & imputação | `larg_sepala`: $	ext{IQR}=0,50$, limites **2,05 cm** e **4,05 cm** (4,4 e 2,0 são candidatos); RMSE: k-NN **0,211** < reg. iterativa **0,261** < média espécie **0,322** < média **0,946** < mediana **1,010**; **14** ausentes (`12 + 2`) | [README_questao_04.md](../questoes_01_a_20/README_questao_04.md) |
| **Q05** | Escala, codificação & pipeline | Estratificação mantém proporção; z-score de 6,7 cm ≈ **1,002**; Min-Max de 4,0 cm = **0,500**; `drop='first'` gera **2** colunas | [README_questao_05.md](../questoes_01_a_20/README_questao_05.md) |
| **Q06** | Regressão Linear | $\hat{y}=1,0657+2,2450x$: 1,0→**3,3107 cm**, 2,0→**5,5557 cm**; MAE cai **59,6%** (0,431→0,174); `especie_virginica` = **+1,886 cm** vs. `setosa` | [README_questao_06.md](../questoes_01_a_20/README_questao_06.md) |
| **Q07** | Regressão Logística | Sigmoide: $z=0 	o \mathbf{0,500}$, $z=2 	o \mathbf{0,881}$, $z=-2 	o \mathbf{0,119}$; odds ratio **17,107**; limiar 0,20 acha **10** virginicas; limiar teórico = **0,167** | [README_questao_07.md](../questoes_01_a_20/README_questao_07.md) |
| **Q08** | k-NN & Árvore | $k=1$ overfitta (1,000 vs. 0,900); Gini raiz = **0,667**, esq = **0,000**, dir = **0,500**, ponderado = **0,333**; X→versicolor, Y→virginica, Z→virginica | [README_questao_08.md](../questoes_01_a_20/README_questao_08.md) |
| **Q09** | Random Forest | Bootstrap + subconjunto de features; OOB estima sem validação (~1/3 fora); Regressão Linear ($R^2=0,982$) vs. RF ($0,983$); colinearidade eleva DP de importância | [README_questao_09.md](../questoes_01_a_20/README_questao_09.md) |
| **Q10** | SVM & prova prática | `poly` com $C=0,1$ (66 vetores, val 0,800) vs. $C=100$ (12 vetores, val 0,967); RBF nas luas (0,933 vs. 0,856); 30 flores têm alta variância por flor | [README_questao_10.md](../questoes_01_a_20/README_questao_10.md) |
| **Q11** | Métricas classificação | `versicolor`: VP=9, FN=1, FP=1, VN=19; Precisão **0,900**, Recall **0,900**, F1 **0,900**; Acurácia **0,933**; custos: limiar 0,50→**11**, limiar 0,70→**30** | [README_questao_11.md](../questoes_01_a_20/README_questao_11.md) |
| **Q12** | Métricas regressão & CV | 5 primeiras flores: MAE = **0,0952 cm**, RMSE ≈ **0,1428 cm** (RMSE > MAE por erros quadráticos); $R^2$ explica **98,2%**; amplitude em 100 divisões ≈ **5 flores**; **24 flores** por dobra em 5-fold (120) | [README_questao_12.md](../questoes_01_a_20/README_questao_12.md) |
| **Q13** | Overfitting & laboratório | Prof. 1: underfitting (gap **0,016**); Prof. 6: overfitting (gap **0,165**); Lasso zera ruído; logística (0,958) escolhida por ficar >= 0,946 (0,972 - 0,026); teste **0,933** (margem +0,003) | [README_questao_13.md](../questoes_01_a_20/README_questao_13.md) |
| **Q14** | K-Means (base) | 4 passos; inércia mede compacidade; `random` atinge inércia **192,037**; `k-means++` + `n_init>=10` estabiliza; ARI avalia aderência final sem vazar rótulo | [README_questao_14.md](../questoes_01_a_20/README_questao_14.md) |
| **Q15** | K-Means (escolha de $k$) | Silhueta max em $k=2$ (**0,580**), escolhido $k=3$; pureza = **0,833** (125/150); inércia cai **82,766** (2→3) e **26,348** (3→4) | [README_questao_15.md](../questoes_01_a_20/README_questao_15.md) |
| **Q16** | Hierárquico & DBSCAN | `single` (100/49/1) dá silhueta **0,503** por encadeamento; `eps=0,3` dá **120** ruídos (80%); `eps=0,7` dá **8** ruídos (**5,33%**) e 2 grupos | [README_questao_16.md](../questoes_01_a_20/README_questao_16.md) |
| **Q17** | PCA & t-SNE | **3** componentes para >= 99% (**99,48%**); 2 PCs caem acurácia de 0,958→0,917; PC1 = tamanho/pétala, PC2 = largura sépala; razão de distâncias em 1000D cai para **0,158** | [README_questao_17.md](../questoes_01_a_20/README_questao_17.md) |
| **Q18** | Reprodutibilidade & erros | Sem semente: **2** valores; com semente 42: **1** valor; 120 flores (115 acertos): acurácia **0,958**, recall **1,000** / **0,950** / **0,925** | [README_questao_18.md](../questoes_01_a_20/README_questao_18.md) |
| **Q19** | Comunicação & rubrica | 120 flores, **115** acertos, **5** erros (todos < 0,80 de confiança); regra < 0,80 encaminha **28** flores (**23,3%**); rubrica (4,3,3,4) = **8,75/10** | [README_questao_19.md](../questoes_01_a_20/README_questao_19.md) |
| **Q20** | Apresentação & encerramento | Nota da apresentação = **8,25/10**; roteiro = **10,0 min** (encurtar blocos técnicos médios se estourar 1 min); recall **0,900** é a meta mais frágil | [README_questao_20.md](../questoes_01_a_20/README_questao_20.md) |

---

## Roteiro da apresentação oral (10 minutos)
1. **Abertura e problema (1,0 min):** Canvas do projeto, decisão apoiada e critérios de sucesso.
2. **Dados e preparação (1,5 min):** Base Iris (150 flores), dicionário, limpeza e `Pipeline` sem vazamento.
3. **Modelos supervisionados e CV (2,0 min):** Comparação em validação cruzada (5×3) e regra de parcimônia.
4. **Avaliação no teste final (2,0 min):** Abertura única do teste (30 flores), acurácia **0,933**, recall mínimo **0,900** e $R^2 = \mathbf{0,970}$.
5. **Agrupamento e redução (1,5 min):** K-Means ($k=3$), DBSCAN (`eps=0,7`), PCA (**99,48%** em 3 PCs) e t-SNE.
6. **Limitações, ética e recomendações (1,5 min):** Amostra pequena (IC amplo), sobreposição versicolor/virginica e revisão humana em baixa confiança.
7. **Encerramento (0,5 min):** Resumo simples e conclusão prática.
