# Dockerfile
FROM n8nio/n8n:1.74.0

ENV TZ=Europe/Paris
# (Facultatif) désactiver la télémétrie si tu veux
ENV N8N_DIAGNOSTICS_ENABLED=false

# Si tu dois ajouter des paquets système ou npm globaux, fais-le ici
# RUN apt-get update && apt-get install -y --no-install-recommends <packages> && rm -rf /var/lib/apt/lists/*

# L'image officielle tourne déjà en user non-root (node)
# Rien d'autre à faire : on garde l'entrypoint par défaut
