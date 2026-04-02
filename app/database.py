import os

from dotenv import load_dotenv
from sqlalchemy import create_engine
from sqlalchemy.orm import declarative_base, sessionmaker

load_dotenv()

# Default lokal memakai SQLite agar mudah dites.
# Saat deploy ke AWS, ganti lewat env DATABASE_URL ke MySQL RDS.
DATABASE_URL = os.getenv("DATABASE_URL", "sqlite:///./todolist.db")

connect_args = {"check_same_thread": False} if DATABASE_URL.startswith("sqlite") else {}

engine = create_engine(DATABASE_URL, pool_pre_ping=True, connect_args=connect_args)
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)
Base = declarative_base()
