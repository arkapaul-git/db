import os
from dotenv import load_dotenv

# Search for .env in current directory, parent directory, or seed root
BASE_DIR = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
load_dotenv(os.path.join(BASE_DIR, ".env"))
load_dotenv(".env")

class Settings:
    APP_NAME: str = "DPIA Privacy Risk Benchmark & Ingestion Studio"
    APP_VERSION: str = "2.4.0"
    API_PORT: int = int(os.getenv("SYSTEM_PORT", "8085"))
    
    # MySQL Database Config
    DB_HOST: str = os.getenv("DB_HOST", "127.0.0.1")
    DB_PORT: int = int(os.getenv("DB_PORT", "3306"))
    DB_USER: str = os.getenv("DB_USER", "root")
    DB_PASSWORD: str = os.getenv("DB_PASSWORD", "mysqlrootpassword")
    DB_NAME: str = os.getenv("DB_NAME", "dpia_privacy_master_db")
    
    # AES-256 Symmetric Key for Encryption Demo
    ENCRYPTION_SECRET: str = os.getenv("ENCRYPTION_SECRET", "super-secret-dpia-benchmark-key-32b")
    
settings = Settings()
