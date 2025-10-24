# run_app.py
import os
import sys
from waitress import serve
from app import app  # importa o Flask app do seu app.py

def resource_path(relative_path):
    """
    Retorna o caminho absoluto para um recurso,
    compatível com o PyInstaller (exe).
    """
    if getattr(sys, 'frozen', False):  # executando via .exe
        base_path = sys._MEIPASS
    else:
        base_path = os.path.abspath(".")
    return os.path.join(base_path, relative_path)

if __name__ == "__main__":
    # Define o host e porta. Altere conforme desejar.
    host = "10.14.102.212"
    port = 8000

    if print(f"Servidor iniciado em http://10.14.102.212:{port}"):

        serve(app, host=host, port=port)
