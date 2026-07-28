FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONPATH=/app

WORKDIR /app

# Serving-only deps — see requirements-serve.txt for why this is not requirements.txt
COPY requirements-serve.txt .
RUN pip install --no-cache-dir -r requirements-serve.txt

COPY app.py .
COPY src/ ./src/
COPY templates/ ./templates/
COPY artifacts/model.pkl artifacts/preprocessor.pkl ./artifacts/

EXPOSE 8080

# 1 worker keeps us inside t2.micro's 1 GB of RAM
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "1", "--threads", "4", "--timeout", "120", "app:app"]
