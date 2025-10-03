# 🚀 Task Manager (Trello Clone)

Веб-приложение для управления задачами и проектами (доски, карточки, дедлайны, приоритеты, drag & drop).  
Стек: **FastAPI + PostgreSQL + Redis + Celery + Vue.js**. SQL — "голый" (без ORM).

---

## 🛠 Стек технологий
- Backend: FastAPI  
- DB: PostgreSQL  
- Cache / Broker: Redis  
- Background tasks: Celery (broker: Redis)  
- Frontend: Vue 3 (Vite)  
- Auth: JWT  
- Dev: Docker / docker-compose (опционально)

---

## 📂 Рекомендуемая структура проекта
project/  
├── backend/  
│   └── app/  
│       ├── api/              # FastAPI роуты (boards, tasks, auth, users)  
│       ├── cache/            # redis helpers (get/set/delete)  
│       ├── celery/           # celery app и задачи (reminders и т.д.)  
│       ├── core/             # config.py, security.py (JWT)  
│       ├── db/               # database connection (Session/async conn)  
│       ├── repositories/     # чистые SQL-запросы (SELECT/INSERT/UPDATE/DELETE)  
│       ├── sql/              # schema.sql, data.sql (DDL/DML)  
│       └── main.py           # FastAPI app  
├── frontend/                 # Vue.js приложение (Vite)  
├── storage/                  # (опционально) файлы/вложения  
├── docker-compose.yml        # (опционально) запуск всех сервисов  
├── requirements.txt          # Python пакеты  
└── README.md

---

## ⚙️ Быстрый старт (локально, без Docker)

1) Клонируй репозиторий:
    git clone <your-repo-url>
    cd project

2) Создай и активируй виртуальное окружение:
    python3 -m venv venv
    # Linux / WSL / macOS
    source venv/bin/activate
    # Windows PowerShell
    venv\Scripts\Activate.ps1

3) Установи зависимости:
    pip install -r requirements.txt

4) Настройки окружения
   Создай файл `.env` в корне (или в backend/app/core) со значениями:
    DATABASE_URL=postgresql://postgres:password@localhost:5432/taskmanager
    REDIS_URL=redis://localhost:6379/0
    JWT_SECRET=change_this_secret

5) Подготовка базы данных (Postgres)
   - Создать базу (локально):
    createdb taskmanager
   - Наложить схему:
    psql -U postgres -d taskmanager -f backend/app/sql/schema.sql
   - (опционально) добавить тестовые данные:
    psql -U postgres -d taskmanager -f backend/app/sql/data.sql

6) Запуск Redis (локально / Docker)
   - Через Docker:
    docker run -d --name redis -p 6379:6379 redis
   - Или в WSL/Ubuntu:
    sudo apt update && sudo apt install redis-server
    sudo service redis-server start

7) Запуск Celery worker (в отдельной консоли, в активированном venv)
    # предположим celery app в backend/app/celery/celery_app.py named celery_app
    celery -A backend.app.celery.celery_app worker --loglevel=info

8) Запуск FastAPI
    uvicorn backend.app.main:app --reload

9) Запуск фронтенда (в отдельной консоли)
    cd frontend
    npm install
    npm run dev
