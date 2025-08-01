# Dockerfile.video2midi
FROM python:3.9-slim

# Créer le répertoire de travail
WORKDIR /app

# Installer les dépendances système nécessaires
# - libgl1, libglib2.0-0 : Pour OpenCV
# - libx11-6, libxext6, libxrender1, libxtst6 : Pour l'affichage X11
# - libsm6, libice6 : Pour la gestion de session
# - ffmpeg : Souvent requis par OpenCV pour certains codecs
RUN apt-get update && apt-get install -y \
    libgl1 \
    libglib2.0-0 \
    libx11-6 \
    libxext6 \
    libxrender1 \
    libxtst6 \
    libsm6 \
    libice6 \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

# Copier le fichier de dépendances Python
COPY requirements.txt .

# Installer les dépendances Python requises par video2midi
RUN pip install --no-cache-dir -r requirements.txt

# Le code source sera monté via un volume dans docker-compose.yml
# Cela permet de modifier le code local et de voir les changements
# immédiatement dans le conteneur.

# Exposer aucun port spécifique car il s'agit d'une application desktop

# La commande par défaut sera définie dans docker-compose.yml
