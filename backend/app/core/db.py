import asyncpg
from fastapi import Depends

async def get_connection():
    conn = await asyncpg.connect(
        user="postgres",
        password="nurtas05",
        database="taskmanager",
        host="localhost",
        port=5432
    )
    try:
        yield conn
    finally:
        await conn.close()
