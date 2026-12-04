# Questão 07 — Aula 07 — Regressão logística: probabilidade, odds e limiar

[← Anterior](README_questao_06.md) | [Índice Geral](../README.md) | [Apresentação AV03](../apresentacao_av03_aluno/README.md) | [Próxima →](README_questao_08.md)

## Prévia e escopo da questão
* **Referência:** Aula 07 — Regressão logística: probabilidade, odds e limiar
* **Síntese do enunciado:** Cálculo da sigmoide para $z \in \{-2, 0, 2\}$ ($e^2 pprox 7,389$), interpretação do *odds ratio* 17,107, contagem de `virginica` reais por limiar (0,20; 0,50; 0,80), trade-off precisão × recall e escolha de limiar.
* **Gráfico correspondente:** [graf_07_sigmoide_e_limiares_logistica_q07.png](../graficos_numerados/graf_07_sigmoide_e_limiares_logistica_q07.png) — *Curva sigmoide e trade-off entre precisão e recall em diferentes limiares*

---

## Resposta completa e desenvolvimento

### Item (a) — Valores da sigmoide $p = rac{1}{1 + e^{-z}}$ ($e^2 pprox 7,389$)
* **$z = 0$:** $p = rac{1}{1 + e^0} = rac{1}{1 + 1} = \mathbf{0,500}$ (50,0%).
* **$z = 2$:** $p = rac{1}{1 + e^{-2}} = rac{1}{1 + rac{1}{7,389}} pprox rac{1}{1 + 0,1353} pprox \mathbf{0,881}$ (88,1%).
* **$z = -2$:** $p = rac{1}{1 + e^{2}} = rac{1}{1 + 7,389} = rac{1}{8,389} pprox \mathbf{0,119}$ (11,9%).

### Item (b) — Interpretação do *odds ratio* 17,107 para `larg_petala`
Com as variáveis padronizadas e mantendo `comp_petala` constante, cada aumento de **1 desvio-padrão** em `larg_petala` multiplica a chance (*odds*) de a flor ser `virginica` por **17,107 vezes**.

### Item (c) — `virginica` verdadeiras encontradas (10 reais) e trade-off precisão × recall
* **Limiar 0,20 (recall 1,00):** $10 	imes 1,00 = \mathbf{10	ext{ virginicas}}$ verdadeiras encontradas (entre 15 previstas).
* **Limiar 0,50 (recall 0,90):** $10 	imes 0,90 = \mathbf{9	ext{ virginicas}}$ verdadeiras encontradas (entre 10 previstas).
* **Limiar 0,80 (recall 0,60):** $10 	imes 0,60 = \mathbf{6	ext{ virginicas}}$ verdadeiras encontradas (entre 6 previstas).
* **Trade-off:** Limiar menor aumenta o **recall** (encontra mais casos reais), mas gera mais **falsos positivos** (reduz a precisão); limiar maior eleva a **precisão**, mas deixa escapar mais casos reais (reduz o recall).

### Item (d) — Escolha de limiar em cenário de alto custo para falso negativo e quem decide
* **Limiar preferido:** **0,20**, pois maximiza o recall (1,00), evitando deixar passar `virginica` quando o falso negativo é mais grave que um falso alarme.
* **Quem decide:** A equipe de **negócio / especialistas do domínio** (em conjunto com a equipe técnica), pois o limiar reflete custos e riscos operacionais do contexto de uso.

---

## Prévia visual do gráfico (Questão 07)

![Curva sigmoide e trade-off entre precisão e recall em diferentes limiares](../graficos_numerados/graf_07_sigmoide_e_limiares_logistica_q07.png)

* **Arquivo de imagem:** `graf_07_sigmoide_e_limiares_logistica_q07.png` (pasta `graficos_numerados/`)
* **Link direto para arquivo de referência:** [atividade_03_machile_learmimg.py](../arquivos_e_links/atividade_03_machile_learmimg.py) | [iris.csv](../arquivos_e_links/iris.csv)
