import os
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

load_dotenv()
user = os.getenv("POSTGRES_USER")
password = os.getenv("POSTGRES_PASSWORD")
port = os.getenv("POSTGRES_PORT")
db = os.getenv("POSTGRES_DB")
url = f"postgresql+psycopg://{user}:{password}@localhost:{port}/{db}"

engine = create_engine(url)

with engine.connect() as conn:
    result = conn.execute(text("SELECT version();"))
    print(result.scalar())