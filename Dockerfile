FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY backend/ ./backend/
COPY data/ ./data/
COPY frontend/ ./frontend/
COPY static/ ./static/
COPY wsgi.py .

RUN mkdir -p /app/instance /app/static/uploads/products \
    && chown -R nobody:nogroup /app

USER nobody:nogroup

EXPOSE 8000

CMD ["gunicorn", "--bind", "0.0.0.0:8000", "--workers", "2", "wsgi:app"]
