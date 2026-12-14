# Churn Prediction

Projeto de análise e modelagem para previsão de churn de clientes usando aprendizado de máquina em Python.

## Visão geral

Este repositório apresenta um fluxo completo para:
- carregar e limpar os dados de churn;
- codificar variáveis categóricas;
- treinar e avaliar modelos de classificação;
- aplicar validação cruzada e técnicas de balanceamento de classes;
- exportar modelos e pipelines para inferência.

## Estrutura do projeto

- `data/`
  - `churn.csv` - dados originais de churn
  - `clear_churn.csv` - dados limpos e pré-processados
- `models/`
  - `onehot_model.pkl` - codificador OneHotEncoder salvo
  - `tree_model.pkl` - modelo de árvore de decisão salvo
- `notebooks/`
  - `data_cleaning.ipynb` - limpeza e preparação de dados
  - `main.ipynb` - pipeline principal de modelagem e avaliação
  - `test_model.ipynb` - teste de inferência dos modelos salvos
- `requirements.txt` - dependências do projeto
- `setup_env.bat` / `setup_env.sh` - cria/usa ambiente virtual e instala dependências (Windows / Linux)
- `run_notebooks.bat` / `run_notebooks.sh` - executa notebooks automaticamente (Windows / Linux)
- `.gitignore` - arquivos e pastas ignorados pelo Git

## Tecnologias

O projeto utiliza:
- `pandas` para manipulação de dados
- `scikit-learn` para modelagem e avaliação
- `imbalanced-learn` para balanceamento de classes via SMOTE e NearMiss
- `matplotlib` para visualização de métricas
- `nbconvert` e `ipykernel` para execução de notebooks

## Como rodar

### Windows

1. Abra o terminal no diretório do projeto:
   ```powershell
   cd C:\Projetos\churn_prediction
   ```
2. Execute o script de configuração:
   ```powershell
   setup_env.bat
   ```
3. Execute todos os notebooks:
   ```powershell
   run_notebooks.bat
   ```

Se preferir executar um notebook isolado:

```powershell
venv\Scripts\python.exe -m nbconvert --execute --ExecutePreprocessor.timeout=600 --inplace notebooks\main.ipynb
```

### Linux / WSL / macOS

1. Abra o terminal no diretório do projeto:
   ```bash
   cd ~/Projetos/churn_prediction
   ```
2. Execute o script de configuração (usa `python3.11` se estiver instalado, senão `python3`):
   ```bash
   ./setup_env.sh
   ```
3. Execute todos os notebooks:
   ```bash
   ./run_notebooks.sh
   ```

Para ativar o ambiente virtual no terminal:

```bash
source venv/bin/activate
```

Se preferir executar um notebook isolado:

```bash
venv/bin/python -m nbconvert --execute --ExecutePreprocessor.timeout=600 --inplace notebooks/main.ipynb
```

> Os scripts `.bat` não funcionam no Linux/WSL; use os `.sh`. Se aparecer "Permission denied", rode `chmod +x setup_env.sh run_notebooks.sh`.

## Resultados e métricas

O notebook `main.ipynb` treina diferentes algoritmos comparando:
- Árvore de decisão
- KNN
- Random Forest

A avaliação foca em métricas como recall, matriz de confusão, curva ROC e precision-recall, além de validação cruzada estratificada.

## Notas de melhoria

- Modelos e pré-processadores são exportados para `models/` para facilitar produção ou testes de inferência.
- O notebook principal demonstra como balancear classes com oversampling e undersampling.

## Contato

Abra uma issue para sugestões ou contribuições.
