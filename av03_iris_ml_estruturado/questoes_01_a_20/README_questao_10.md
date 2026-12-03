# Questão 10 — Aula 10 — SVM e prova prática simulada

[← Anterior](README_questao_09.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_11.md)

## Prévia e escopo da questão
* **Referência:** Aula 10 — SVM e prova prática simulada
* **Síntese do enunciado:** Papel do parâmetro $C$ (ilustrado no kernel `poly`), SVM linear vs. RBF nas duas luas e na base Iris, limitação de validação única de 30 flores e fluxo da prova prática simulada na base Wine.
* **Gráfico correspondente:** [graf_10_svm_luas_linear_vs_rbf_q10.png](../graficos_numerados/graf_10_svm_luas_linear_vs_rbf_q10.png) — *Fronteira de decisão do SVM linear e RBF no conjunto sintético duas luas*

---

## Resposta completa e desenvolvimento

### Item (a) — O que $C$ controla e ilustração no kernel `poly`
$C$ controla o compromisso entre **margem ampla** e **penalização de erros de treino** (regularização inversa: $C$ menor = mais regularizado/margem mais larga; $C$ maior = margem mais estreita e ajuste mais rígido). No kernel `poly`, com **$C=0,1$** há **66** vetores de suporte e acurácias de **0,833** (treino) e **0,800** (validação); ao subir para **$C=10$** (20 vetores) e **$C=100$** (12 vetores), as acurácias sobem para **0,989** (treino) e **0,967** (validação).

### Item (b) — Kernel RBF nas duas luas vs. base Iris
Nas **duas luas**, a fronteira é não linear e o **RBF** curva a decisão alcançando **0,933** de validação contra **0,856** do kernel **linear**. Nas **íris**, as classes já são quase separáveis por hiperplanos lineares, de modo que um kernel linear pode ser suficiente e menos propenso a sobreajuste.

### Item (c) — Validação de 30 flores e alternativa recomendada
Com **30 flores**, cada flor equivale a **3,33 pontos percentuais** ($1/30$), tornando diferenças de 1 ou 2 flores pouco conclusivas. Deve-se usar **validação cruzada estratificada (*k-fold*)** para obter média e dispersão mais estáveis.

### Item (d) — Fluxo da prova prática (base Wine) e confiabilidade de 0,972
* **Sequência:** (1) exploração e baseline; (2) divisão estratificada isolando o teste; (3) pré-processamento dentro de `Pipeline`; (4) comparação/escolha na validação; (5) abertura **única** do teste final.
* **Confiabilidade:** O **0,972** no teste é confiável porque o teste permaneceu isolado durante toda a modelagem e escolha de hiperparâmetros.

---

## Prévia visual do gráfico (Questão 10)

![Fronteira de decisão do SVM linear e RBF no conjunto sintético duas luas](../graficos_numerados/graf_10_svm_luas_linear_vs_rbf_q10.png)

* **Arquivo de imagem:** `graf_10_svm_luas_linear_vs_rbf_q10.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
