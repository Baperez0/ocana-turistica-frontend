# Backend - FastAPI

Backend API para la aplicación de turismo Ocana Turistica (Alternativa Python).

## Tecnologías

- **FastAPI**
- **Python 3.11+**
- **PostgreSQL**
- **SQLAlchemy**
- **Pydantic**
- **Firebase Admin SDK**

## Configuración

### 1. Requisitos previos

- Python 3.11 o superior
- PostgreSQL 14+

### 2. Virtual Environment

```bash
python -m venv venv

# Windows
venv\Scripts\activate

# Linux/Mac
source venv/bin/activate
```

### 3. Instalar dependencias

```bash
pip install -r requirements.txt
```

### 4. Base de datos

```sql
CREATE DATABASE ocana_turistica;
```

### 5. Variables de entorno

Crear archivo `.env`:

```env
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/ocana_turistica
SECRET_KEY=your-secret-key-change-in-production
FIREBASE_CREDENTIALS_PATH=./firebase-credentials.json
```

### 6. Ejecutar

```bash
# Desarrollo con hot reload
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

# Producción
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

## Endpoints

- **Health Check**: `GET http://localhost:8000/health`
- **API Docs**: `http://localhost:8000/docs` (Swagger UI)
- **ReDoc**: `http://localhost:8000/redoc`

## Estructura del proyecto

```
backend-fastapi/
├── app/
│   ├── __init__.py
│   ├── main.py              # Aplicación principal
│   ├── config.py            # Configuración
│   ├── models/              # Modelos SQLAlchemy
│   ├── schemas/             # Schemas Pydantic
│   ├── routers/             # Endpoints
│   ├── services/            # Lógica de negocio
│   └── utils/               # Utilidades
├── requirements.txt
└── .env
```

## Desarrollo

### Hot Reload

Con `--reload`, los cambios se recargan automáticamente.

### Testing

```bash
pytest
```

