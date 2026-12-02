# Projeto de Machine Learning – Estrutura de Critérios (1 a 10)

Repositório pronto para versionamento no **GitHub**, estruturado segundo os **10 critérios** de avaliação e execução de projetos de *Machine Learning* e Ciência de Dados.

## Estrutura do Repositório

```text
ml-projeto-criterios/
├── .gitignore
├── Makefile
├── requirements.txt
├── README.md
├── data/
│   ├── raw/
│   └── processed/
├── notebooks/
├── src/
│   ├── __init__.py
│   ├── config.py
│   ├── pipeline.py
│   └── evaluate.py
├── tests/
│   └── test_pipeline.py
├── models/
├── reports/
│   └── figures/
└── docs/
    └── criterios/
        ├── criterio_01_canvas_e_definicao_do_problema/
        ├── criterio_02_dados_e_analise_exploratoria/
        ├── criterio_03_divisao_e_pre_processamento_sem_vazamento/
        ├── criterio_04_modelos_supervisionados_e_comparacao/
        ├── criterio_05_avaliacao_e_teste_final/
        ├── criterio_06_agrupamento_e_reducao_de_dimensionalidade/
        ├── criterio_07_interpretabilidade_e_analise_de_erros/
        ├── criterio_08_reprodutibilidade_e_organizacao/
        ├── criterio_09_comunicacao_de_defesa_oral/
        └── criterio_10_total_de_pontos/
```

## Critérios Cobertos

1. **Critério 1 – Canvas e definição do problema** (10%)
2. **Critério 2 – Dados e análise exploratória (EDA)** (12%)
3. **Critério 3 – Divisão e pré-processamento sem vazamento** (14%)
4. **Critério 4 – Modelos supervisionados e comparação** (14%)
5. **Critério 5 – Avaliação e teste final** (12%)
6. **Critério 6 – Agrupamento e redução de dimensionalidade** (8%)
7. **Critério 7 – Interpretabilidade e análise de erros** (10%)
8. **Critério 8 – Reprodutividade e organização** (10%)
9. **Critério 9 – Comunicação de defesa oral** (10%)
10. **Critério 10 – Total de pontos** (consolidação ponderada via `src/evaluate.py` e `docs/criterios/criterio_10_total_de_pontos/avaliacao_criterios_ml.xlsx`)

## Como Executar

```bash
python -m venv .venv
source .venv/bin/activate  # no Windows: .venv\Scripts\activate
pip install -r requirements.txt
pytest -q
python src/evaluate.py
```

## Subir no GitHub

```bash
git init
git add .
git commit -m "feat: estrutura inicial do projeto ML com critérios 1 a 10"
git branch -M main
git remote add origin <URL_DO_SEU_REPOSITORIO>
git push -u origin main
```
