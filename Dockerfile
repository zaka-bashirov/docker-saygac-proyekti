# 1. Rəsmi Python obrazından başla
FROM python:3.9-slim-buster

# 2. Konteyner daxilində işçi qovluq yarat
WORKDIR /code

# 3. Lazım olan faylları kopyala
COPY requirements.txt requirements.txt

# 4. Kitabxanaları quraşdır
RUN pip install -r requirements.txt

# 5. Bütün kodlarımızı kopyala
COPY . .

# 6. Tətbiqi işə sal
CMD ["python", "app.py"]
