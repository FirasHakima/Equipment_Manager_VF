# Image officielle Python l?g?re (compatible Python 3.10+)
FROM python:3.11-slim

# Emp?che Python de g?n?rer des fichiers .pyc et active l'affichage direct des logs
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# R?pertoire de travail dans le conteneur
WORKDIR /app

# Copier et installer les d?pendances en premier (optimisation du cache Docker)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copier le reste du code de l'application
COPY . .

# Exposer le port utilis? par Flask
EXPOSE 5000

# D?marrer l'application
CMD ["python", "run.py"]
