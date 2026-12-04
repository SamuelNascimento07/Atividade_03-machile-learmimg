# Questão 19 — Aula 19 — Comunicação de resultados: relatório, resumo e ensaio

[← Anterior](README_questao_18.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_20.md)

## Prévia e escopo da questão
* **Referência:** Aula 19 — Comunicação de resultados: relatório, resumo e ensaio
* **Síntese do enunciado:** Contagem de flores, acertos, erros, acurácia e faixas de erro na tabela de confiança (3/1, 25/22, 44/44, 48/48), impacto da regra de encaminhamento (< 0,80), resumo em linguagem simples (até 5 linhas) e nota de rubrica (4, 3, 3, 4).
* **Gráfico correspondente:** [graf_19_confianca_vs_taxa_acerto_q19.png](../graficos_numerados/graf_19_confianca_vs_taxa_acerto_q19.png) — *Distribuição de flores, acertos e taxa de acerto por faixa de confiança*

---

## Resposta completa e desenvolvimento

### Item (a) — Totais, acurácia e faixas de erro (120 flores)
* **Total de flores:** $3 + 25 + 44 + 48 = \mathbf{120}$.
* **Total de acertos:** $1 + 22 + 44 + 48 = \mathbf{115}$.
* **Total de erros:** $120 - 115 = \mathbf{5}$.
* **Acurácia geral:** $rac{115}{120} pprox \mathbf{0,958}$ (95,8%).
* **Onde estão os erros:** Todos os **5 erros** estão nas faixas de menor confiança (**2** em `< 0,60` e **3** em `0,60 a 0,80`); acima de `0,80`, a taxa de acerto é **100,0%**.

### Item (b) — Regra de encaminhamento (confiança < 0,80)
* **Flores encaminhadas:** $3 + 25 = \mathbf{28	ext{ flores}}$ ($rac{28}{120} pprox \mathbf{23,3\%}$).
* **Erros capturados:** Captura **todos os 5 erros (100%)**, deixando **92 flores** (76,7%) com 100% de acerto na validação cruzada.
* **Custo operacional:** Exige revisão manual de **23 flores corretas** ($1 + 22$), reduzindo a automação direta.

### Item (c) — Resumo em linguagem simples (até 5 linhas)
* Analisamos 150 flores de íris de três espécies para identificar a espécie a partir de quatro medidas simples.
* Em 30 flores inéditas, o modelo final acertou 93,3% das vezes (faixa provável entre 83% e 100%).
* A espécie *setosa* é separada com facilidade; a maior dúvida ocorre entre *versicolor* e *virginica*.
* O comprimento da pétala é estimado com erro médio em torno de 0,1–0,2 cm.
* Por ser uma base pequena, previsões com baixa confiança devem ser conferidas por um especialista.

### Item (d) — Conversão da rubrica (4, 3, 3, 4) para escala 0 a 10
* **Soma:** $4 + 3 + 3 + 4 = \mathbf{14}$ de **16** pontos possíveis.
* **Nota:** $rac{14}{16} 	imes 10 = 0,875 	imes 10 = \mathbf{8,75}$.

---

## Prévia visual do gráfico (Questão 19)

![Distribuição de flores, acertos e taxa de acerto por faixa de confiança](../graficos_numerados/graf_19_confianca_vs_taxa_acerto_q19.png)

* **Arquivo de imagem:** `graf_19_confianca_vs_taxa_acerto_q19.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
