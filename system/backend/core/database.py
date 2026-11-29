import pymysql
import pymysql.cursors
from contextlib import contextmanager
from typing import Generator, List, Dict, Any
from .config import settings

def get_raw_connection():
    """Returns a direct PyMySQL connection with DictCursor."""
    return pymysql.connect(
        host=settings.DB_HOST,
        port=settings.DB_PORT,
        user=settings.DB_USER,
        password=settings.DB_PASSWORD,
        database=settings.DB_NAME,
        charset="utf8mb4",
        autocommit=False,
        cursorclass=pymysql.cursors.DictCursor
    )

@contextmanager
def get_db_cursor() -> Generator[pymysql.cursors.DictCursor, None, None]:
    """Context manager yielding a transactional cursor with auto-commit/rollback."""
    conn = get_raw_connection()
    try:
        with conn.cursor() as cursor:
            yield cursor
        conn.commit()
    except Exception as e:
        conn.rollback()
        raise e
    finally:
        conn.close()

def query_all(sql: str, params: tuple = None) -> List[Dict[str, Any]]:
    """Helper to query multiple rows."""
    with get_db_cursor() as cursor:
        cursor.execute(sql, params or ())
        return cursor.fetchall()

def query_one(sql: str, params: tuple = None) -> Dict[str, Any]:
    """Helper to query single row."""
    with get_db_cursor() as cursor:
        cursor.execute(sql, params or ())
        return cursor.fetchone()

def execute_write(sql: str, params: tuple = None) -> int:
    """Helper to execute INSERT/UPDATE/DELETE and return lastrowid."""
    with get_db_cursor() as cursor:
        cursor.execute(sql, params or ())
        return cursor.lastrowid
