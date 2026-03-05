# Оптимизированный Dockerfile
FROM python:3.11-slim

WORKDIR /app

# Сначала зависимости (меняются редко)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Потом код (меняется часто)
COPY . .

EXPOSE 5000
CMD ["python", "app.py"]