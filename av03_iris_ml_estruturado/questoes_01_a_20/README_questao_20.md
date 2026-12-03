# Questão 20 — Aula 20 — Apresentações finais, devolutiva e encerramento

[← Anterior](README_questao_19.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](../apresentacao_av03_aluno/README.md)

## Prévia e escopo da questão
* **Referência:** Aula 20 — Apresentações finais, devolutiva e encerramento
* **Síntese do enunciado:** Cálculo da nota ponderada da apresentação (notas 3, 4, 4, 3, 2, 4 com pesos 2,5; 2,0; 1,5; 1,5; 1,5; 1,0), soma do roteiro de 10 minutos e qual bloco encurtar em caso de estouro de 1 minuto, metas do Canvas vs. teste e justificativa final da escolha do modelo.
* **Gráfico correspondente:** [graf_20_canvas_previsto_realizado_e_roteiro_q20.png](../graficos_numerados/graf_20_canvas_previsto_realizado_e_roteiro_q20.png) — *Comparação de metas vs. resultados do Canvas e distribuição do roteiro de 10 min*

---

## Resposta completa e desenvolvimento

### Item (a) — Cálculo da nota ponderada da apresentação
$$	ext{Nota} = \left(rac{3}{4}	imes 2,5ight) + \left(rac{4}{4}	imes 2,0ight) + \left(rac{4}{4}	imes 1,5ight) + \left(rac{3}{4}	imes 1,5ight) + \left(rac{2}{4}	imes 1,5ight) + \left(rac{4}{4}	imes 1,0ight)$$
$$	ext{Nota} = 1,875 + 2,000 + 1,500 + 1,125 + 0,750 + 1,000 = \mathbf{8,25}	ext{ (em 10,0)}$$

### Item (b) — Roteiro de 10 minutos e ajuste em caso de estouro de 1 minuto
* **Soma:** $1,0 + 1,5 + 2,0 + 2,0 + 1,5 + 1,5 + 0,5 = \mathbf{10,0	ext{ minutos}}$.
* **O que encurtar:** Reduzir detalhes técnicos intermediários (como trechos de preparação/modelagem de 2,0 min), preservando a **conclusão**, **limitações** e **recomendações** para não perder a mensagem principal.

### Item (c) — Metas do Canvas vs. teste, meta mais frágil e declaração transparente
* **Todas atingidas?** Sim: acurácia **0,933** (>= 0,93), menor recall **0,900** (>= 0,90) e $R^2$ **0,970** (>= 0,90).
* **Meta mais frágil:** O **menor recall por espécie (0,900)**, exatamente no limite mínimo em 10 flores por classe (1 erro adicional já reduziria para 0,800).
* **Declaração à plateia:** Informar com transparência que as metas foram atingidas, mas com margem estreita devido ao tamanho reduzido do teste (30 flores) e intervalo de confiança amplo.

### Item (d) — Justificativa concisa da escolha da Regressão Logística
Escolhemos a **Regressão Logística** (acurácia média **0,958 ± 0,031** na validação cruzada 5×3) porque ficou dentro de **1 desvio-padrão** do melhor modelo (**SVM**, **0,972 ± 0,026**, limite inferior **0,946**), oferecendo desempenho equivalente com maior simplicidade, transparência e menor risco de sobreajuste.

---

## Prévia visual do gráfico (Questão 20)

![Comparação de metas vs. resultados do Canvas e distribuição do roteiro de 10 min](../graficos_numerados/graf_20_canvas_previsto_realizado_e_roteiro_q20.png)

* **Arquivo de imagem:** `graf_20_canvas_previsto_realizado_e_roteiro_q20.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
