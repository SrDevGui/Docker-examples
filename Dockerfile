# Usa uma imagem oficial leve do Python
FROM python:3.11-slim

# Define o diretório de trabalho
WORKDIR /code

# Copia o arquivo de dependências primeiro (para otimizar o cache do Docker)
COPY requirements.txt .

# Instala as dependências
RUN pip install --no-cache-dir -r requirements.txt

# Copia o restante do código da pasta app para dentro do container
COPY ./app ./app

# Expõe a porta que o FastAPI vai usar
EXPOSE 8000

# Comando para rodar a aplicação com Reload automático (útil no desenvolvimento)
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]