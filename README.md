# n8n + Worker + Redis + Postgres (Docker)

Stack de prod légère et de dev pour **n8n** avec **mode queue (Redis)** et **Postgres** persistant.

- Ollama local url
http://host.docker.internal:11434

## 📦 Contenu
- `n8n` (web UI)  
- `n8n-worker` (exécutions en file)  
- `redis` (queue Bull)  
- `postgres` (base de données)  
- Volumes/Bind mounts pour la persistance

> ⚠️ Assure-toi d’avoir un `.env` avec au minimum `N8N_ENCRYPTION_KEY` défini (voir plus bas).

---

## ✅ Prérequis
- Docker & Docker Compose
- Port `5678` libre (UI n8n)
- (Optionnel) `openssl` pour générer une clé

---

## 🔐 Variables d’environnement (`.env`)
Crée un fichier `.env` à côté du `docker-compose.yml` :

```dotenv
# Réseau / URL
N8N_HOST=localhost
N8N_PROTOCOL=http
WEBHOOK_URL=http://localhost:5678/

# DB
POSTGRES_USER=n8n
POSTGRES_PASSWORD=n8n
POSTGRES_DB=n8n

# Clé de chiffrement pour les identifiants (OBLIGATOIRE)
# Génère-la :
#   openssl rand -base64 32
N8N_ENCRYPTION_KEY=remplace_moi_par_une_chaine_secrete



🔧 Paramètres clés
Exécution en queue (Redis) :
EXECUTIONS_MODE: queue
QUEUE_BULL_REDIS_HOST: redis
QUEUE_BULL_REDIS_PORT: 6379
QUEUE_BULL_REDIS_DB: 0

Base Postgres :
DB_TYPE: postgresdb
DB_POSTGRESDB_HOST: postgres
DB_POSTGRESDB_PORT: 5432
DB_POSTGRESDB_DATABASE: ${POSTGRES_DB:-n8n}
DB_POSTGRESDB_USER: ${POSTGRES_USER:-n8n}
DB_POSTGRESDB_PASSWORD: ${POSTGRES_PASSWORD:-n8n}

Timezone & URLs :
GENERIC_TIMEZONE: Europe/Paris
N8N_HOST: localhost
N8N_PROTOCOL: http
WEBHOOK_URL: http://localhost:5678/
```

---

## ▶️ Installation & Lancement

### Cloner le projet
```bash
git clone https://github.com/tonrepo/n8n-docker.git
cd n8n-docker
```

### Lancer la stack
```bash
docker compose up -d --build
```

### Redémarrer la stack
```bash
docker compose up -d --build
```

### Arrêter la stack
```bash
docker compose down
```

### Vérifier les logs
```bash
docker compose logs -f n8n
docker compose logs -f n8n-worker
```

### 🧹 Nettoyage complet
⚠️ Supprime containers et données (irréversible) :
```bash
docker compose down -v
```

### Accéder à l’UI

👉 http://localhost:5678


### Volumes / Persistance

Deux options possibles :

Option A — Volumes nommés (par défaut)

Simples et gérés par Docker.

Sauvegardes moins explicites.

Option B — Bind mounts (recommandé en dev et petite prod)

Contrôle complet des fichiers (./data/...).

Sauvegardes/restauration plus simples.




### 🛟 Sauvegardes & Restauration
Sauvegarder Postgres
```bash
docker compose exec -T postgres \
  pg_dump -U "$POSTGRES_USER" -d "$POSTGRES_DB" > backup_$(date +%F).sql
```

Restaurer Postgres
```bash
docker compose stop n8n n8n-worker
docker compose exec -T postgres \
  psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" < backup_YYYY-MM-DD.sql
docker compose start n8n n8n-worker

```

Exporter les workflows n8n

Depuis l’UI (export manuel).

Ou via l’API n8n.





### ⬆️ Mise à jour de n8n
Sauvegarde obligatoire

Dump Postgres (cf. ci-dessus).

Export des workflows.

Changer la version de n8n

Si tu utilises le Dockerfile :

```bash
FROM n8nio/n8n:<nouvelle_version>
```

Si tu utilises directement l’image dans docker-compose.yml :

```yaml
services:
  n8n:
    image: n8nio/n8n:<nouvelle_version>
  n8n-worker:
    image: n8nio/n8n:<nouvelle_version>
```

⚠️ Mets la même version pour n8n et n8n-worker.

Mettre à jour les images
```bash
docker compose pull     # si tu utilises image:
docker compose build --no-cache  # si tu utilises le Dockerfile
```



