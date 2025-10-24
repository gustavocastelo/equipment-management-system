from distutils.core import setup
import py2exe

setup(
    windows=[{'script': 'app.py'}],  # Para app sem console; use 'console' se quiser ver logs
    options={
        'py2exe': {
            'bundle_files': 1,  # Empacota tudo em um .exe
            'compressed': True,  # Comprime para reduzir tamanho
            'includes': ['flask'],  # Inclua dependências como 'flask', 'jinja2', etc.
            'excludes': ['tkinter'],  # Exclua módulos desnecessários para otimizar
        }
    },
    zipfile=None,  # Para um único arquivo
    name='MeuAppFlask',  # Nome do .exe
    description='App Flask em Executável'
)