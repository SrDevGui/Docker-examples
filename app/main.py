from fastapi import FastAPI

app = FastAPI()

@app.get("/")
def home():
    return {"mensagem": "API rodando no Docker!", "sucesso": True}

@app.get("/status")
def status():
    return {"status": "online", "versao": "1.0.0"}