FROM python:3.13.11-slim

# Copie de l'exécutable uv depuis l'image officielle d'Astral (Meilleure pratique)
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Installation des dépendances système requises (git est nécessaire pour dbt)
RUN apt-get update && apt-get install -y git wget && rm -rf /var/lib/apt/lists/*

# Définition du répertoire de travail
WORKDIR /app

# Copie des dépendances
COPY requirements.txt.

# Installation ultra-rapide avec uv dans l'environnement système Python
RUN uv pip install --system --no-cache-dir -r requirements.txt

# Maintient le conteneur actif en arrière-plan
ENTRYPOINT ["tail", "-f", "/dev/null"]