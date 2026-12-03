# Questão 04 — Aula 04 — Qualidade dos dados: faltantes, duplicadas e outliers

[← Anterior](README_questao_03.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_05.md)

## Prévia e escopo da questão
* **Referência:** Aula 04 — Qualidade dos dados: faltantes, duplicadas e outliers
* **Síntese do enunciado:** Cálculo dos limites do IQR para `larg_sepala` ($Q1=2,80$, $Q3=3,30$), análise de 4,4 cm e 2,0 cm, justificativa para manter outliers e 3 duplicadas, ordenação do RMSE de imputação e contagem das 14 células ausentes.
* **Gráfico correspondente:** [graf_04_outliers_iqr_e_imputacao_q04.png](../graficos_numerados/graf_04_outliers_iqr_e_imputacao_q04.png) — *Limites IQR em larg_sepala e RMSE das estratégias de imputação*

---

## Resposta completa e desenvolvimento

### Item (a) — Limites do IQR e avaliação de 4,4 cm e 2,0 cm
* $	ext{IQR} = Q3 - Q1 = 3,30 - 2,80 = \mathbf{0,50	ext{ cm}}$.
* $	ext{Limite inferior} = Q1 - 1,5 	imes 	ext{IQR} = 2,80 - 1,5 	imes 0,50 = 2,80 - 0,75 = \mathbf{2,05	ext{ cm}}$.
* $	ext{Limite superior} = Q3 + 1,5 	imes 	ext{IQR} = 3,30 + 1,5 	imes 0,50 = 3,30 + 0,75 = \mathbf{4,05	ext{ cm}}$.
* **4,4 cm** (> 4,05 cm) e **2,0 cm** (< 2,05 cm) **são candidatos a *outlier*** pelo critério do IQR.

### Item (b) — Justificativa para manter outliers e 3 linhas duplicadas
* **Outliers:** Os 4 registros fora do IQR em `larg_sepala` são variações biológicas plausíveis das espécies, não erros de digitação; removê-los descartaria dados reais.
* **Duplicadas:** Em medições físicas arredondadas a 1 casa decimal em 4 variáveis, duas flores distintas podem apresentar exatamente os mesmos valores; excluir duplicatas sem critério de domínio removeria observações legítimas.

### Item (c) — Ordenação por RMSE (menor para maior erro) e cálculo apenas no treino
1. **k-NN (5 vizinhos):** `0,211 cm`
2. **Regressão iterativa:** `0,261 cm`
3. **Média dentro da espécie:** `0,322 cm`
4. **Média da coluna:** `0,946 cm`
5. **Mediana da coluna:** `1,010 cm`
* **Padrão:** Métodos que aproveitam outras variáveis ou a estrutura local/da espécie erram muito menos do que estatísticas globais da coluna inteira, que misturam espécies diferentes.
* **Por que calcular só no treino:** Evita **vazamento de dados** da validação e do teste para a etapa de preparação.

### Item (d) — Por que restaram 14 células ausentes e não 12?
Além das **12** células apagadas diretamente, **2** células com valores fisicamente impossíveis (1 sinal negativo e 1 vírgula deslocada) foram convertidas em `NaN` na limpeza (`12 + 2 = 14`).

---

## Prévia visual do gráfico (Questão 04)

![Limites IQR em larg_sepala e RMSE das estratégias de imputação](../graficos_numerados/graf_04_outliers_iqr_e_imputacao_q04.png)

* **Arquivo de imagem:** `graf_04_outliers_iqr_e_imputacao_q04.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
