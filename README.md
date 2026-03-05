# День 2: Создание Docker образов

## Что изучил

✅ Написал свой первый Dockerfile  
✅ Собрал образ Flask приложения  
✅ Понял концепцию слоёв и кэширования  
✅ Создал .dockerignore  
✅ Опубликовал образ на Docker Hub  

## Мой Dockerfile

```dockerfile
FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

EXPOSE 5000

CMD ["python", "app.py"]
```

https://hub.docker.com/r/chipsinka/my-flask-app

## Оптимизация
1. Нужно использовать `.dockeringore`
2. Правильно копировать зависимости
Плохо (медленно):

COPY . .
RUN pip install -r requirements.txt

Копировать
При любом изменении кода → переустановка всех зависимостей!

Хорошо (быстро):

COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .