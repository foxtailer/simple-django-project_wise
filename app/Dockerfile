FROM python:3.11.9-alpine

WORKDIR /app

ENV PYTHONUNBUFFERED=1

RUN pip install --upgrade pip

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN chmod +x /app/entrypoint.sh

ENTRYPOINT ["sh", "/app/entrypoint.sh"]

# Запуск Gunicorn на порту от Render ($PORT)
CMD ["sh", "-c", "gunicorn wise.wsgi:application --bind 0.0.0.0:${PORT:-8000}"]
