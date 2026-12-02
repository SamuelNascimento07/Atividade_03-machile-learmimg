[README.md](https://github.com/user-attachments/files/35771023/README.md)
# Identificação de Espécies de Íris — Machine Learning Aplicado (Aulas 1 a 20)

**Instituição:** CETAM — Técnico em Inteligência Artificial  
**Componente:** Machine Learning Aplicado (60h)  
**Equipe:**
- Samuel do Nascimento
- João Vitor Carvalho

---

## Sobre o Projeto
Este projeto aplica o ciclo completo de Machine Learning utilizando a base clássica **Iris** (Ronald Fisher, 1936; repositório UCI), composta por **150 amostras** de três espécies (*Iris setosa*, *Iris versicolor* e *Iris virginica*) e **4 medidas morfológicas em centímetros** (`comp_sepala`, `larg_sepala`, `comp_petala`, `larg_petala`).

O projeto resolve três frentes de aprendizado de máquina:
1. **Classificação Supervisionada:** Identificar a espécie da flor a partir das 4 medidas.
2. **Regressão Supervisionada:** Estimar o comprimento da pétala (`comp_petala`) com base nas demais medidas e na espécie.
3. **Aprendizado Não Supervisionado:** Descobrir agrupamentos naturais (K-Means, Hierárquico, DBSCAN) e reduzir dimensionalidade (PCA, t-SNE).

---

## Estrutura do Repositório
- `data/`: Conjunto de dados original (`iris.csv`).
- `notebooks/`: Notebook completo contendo as Aulas 1 a 20 e as respostas das questões avaliativas.
- `src/`: Scripts Python modularizados para pré-processamento, treinamento e avaliação reprodutível.
- `models/`: Diretório destinado aos pipelines serializados (`.joblib`).
- `reports/`: Relatórios e métricas consolidadas (`metricas.json`).

---

## Como Reproduzir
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

## Limitações e Ética
- **Tamanho da amostra:** Com 150 flores (90 treino, 30 validação, 30 teste), cada erro no conjunto de teste representa 3,33 pontos percentuais na acurácia.
- **Uso responsável:** O cenário de aplicação em campo é estritamente didático; o modelo não deve ser generalizado para outras espécies botânicas sem nova coleta e validação por especialistas.
