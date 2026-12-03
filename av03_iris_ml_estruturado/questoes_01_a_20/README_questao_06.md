# Questão 06 — Aula 06 — Regressão linear: comprimento da pétala

[← Anterior](README_questao_05.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_07.md)

## Prévia e escopo da questão
* **Referência:** Aula 06 — Regressão linear: comprimento da pétala
* **Síntese do enunciado:** Previsões com reta simples ($b_0=1,0657$, $b_1=2,2450$) para `larg_petala` de 1,0 cm e 2,0 cm, redução percentual do MAE do modelo 1 ao 3, análise dos resíduos e interpretação de `especie_virginica = 1,886`.
* **Gráfico correspondente:** [graf_06_regressao_linear_residuos_q06.png](../graficos_numerados/graf_06_regressao_linear_residuos_q06.png) — *Diagnóstico de previsto vs. real e resíduos da regressão linear múltipla*

---

## Resposta completa e desenvolvimento

### Item (a) — Previsões pela reta simples e interpretação de $b_1$
Equação: $\hat{y} = 1,0657 + 2,2450 	imes 	ext{larg\_petala}$.
* Para `larg_petala = 1,0 cm`: $\hat{y} = 1,0657 + 2,2450(1,0) = \mathbf{3,3107	ext{ cm}}$.
* Para `larg_petala = 2,0 cm`: $\hat{y} = 1,0657 + 2,2450(2,0) = \mathbf{5,5557	ext{ cm}}$.
* **Interpretação de $b_1$ (2,2450):** Cada aumento de **1,0 cm** na largura da pétala associa-se, em média, a um acréscimo de **2,2450 cm** no comprimento da pétala.

### Item (b) — Queda percentual do MAE (Modelo 1 → Modelo 3) e metas
* Redução do MAE de **0,431 cm** para **0,174 cm**:
  $$rac{0,431 - 0,174}{0,431} = rac{0,257}{0,431} pprox \mathbf{59,6\%}$$
* **Superam baseline e meta?** Sim. O baseline obteve $R^2 = -0,002$, e os três modelos superam amplamente esse valor e atingem a meta de $R^2 \ge 0,90$ na validação (**0,907**, **0,974** e **0,982**).

### Item (c) — Resíduos do Modelo 3 (média 0,060 cm)
* **Média próxima de zero (0,060 cm):** Indica ausência de viés sistemático forte (os erros positivos e negativos se equilibram).
* **Padrão curvo nos resíduos:** Indicaria **não linearidade** residual não capturada pelo modelo linear.

### Item (d) — Significado de `especie_virginica = 1,886` no Modelo 3
Mantendo as três medidas numéricas constantes, uma flor `virginica` tem, em média, comprimento de pétala **1,886 cm maior** do que uma flor da espécie de referência (`setosa`).

---

## Prévia visual do gráfico (Questão 06)

![Diagnóstico de previsto vs. real e resíduos da regressão linear múltipla](../graficos_numerados/graf_06_regressao_linear_residuos_q06.png)

* **Arquivo de imagem:** `graf_06_regressao_linear_residuos_q06.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
