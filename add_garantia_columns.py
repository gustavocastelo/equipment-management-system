from app import app, db
from models import Garantia

with app.app_context():
    # Adicionar as colunas manualmente (alternativa se a migração automática não funcionar)
    try:
        # Verificar se as colunas já existem
        from sqlalchemy import text

        # Adicionar coluna nota_fiscal_garantia se não existir
        db.session.execute(text(
            "ALTER TABLE garantias ADD COLUMN IF NOT EXISTS nota_fiscal_garantia VARCHAR(255)"
        ))

        # Adicionar coluna nota_recolhimento se não existir
        db.session.execute(text(
            "ALTER TABLE garantias ADD COLUMN IF NOT EXISTS nota_recolhimento VARCHAR(255)"
        ))

        # Adicionar coluna nota_entrega se não existir
        db.session.execute(text(
            "ALTER TABLE garantias ADD COLUMN IF NOT EXISTS nota_entrega VARCHAR(255)"
        ))

        db.session.commit()
        print("Colunas adicionadas com sucesso!")

    except Exception as e:
        db.session.rollback()
        print(f"Erro ao adicionar colunas: {e}")