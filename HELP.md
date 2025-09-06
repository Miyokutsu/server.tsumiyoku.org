# Monorepo Deploy (PostgreSQL) — gov + world (wiki)

Ce pack suppose un **monorepo** avec deux modules :

- `modules/gov`  (service gouvernemental Spring Boot)
- `modules/world` (wiki/annonces Spring Boot)

Le **Dockerfile racine n'est pas requis** : `docker-compose.yml` construit directement les **Dockerfiles enfants**.

## Prérequis

- VM (Oracle Always Free ou autre) avec Docker + Compose installés
- DNS : `tsumiyoku.org` et `gov.tsumiyoku.org` pointent sur la VM

## Utilisation

1. Place ce pack à la **racine du monorepo** (même niveau que `modules/`).
2. Remplis `.env` (Postgres + Discord).
3. Lancer :
   ```bash
   docker compose up -d --build
   docker compose logs -f caddy

Wiki : https://tsumiyoku.org → service world (8082)

Gov : https://gov.tsumiyoku.org → service gov (8080)

## Structure
docker-compose.yml : caddy, pg, gov, world

Caddyfile : reverse proxy + TLS auto

.env : secrets (non commité en repo public !)

db/init/01-init.sql : crée tsumi_gov, tsumi_world et rôles

modules/*/Dockerfile : build Maven par module

backup/backup.sh : sauvegardes

## Notes
Les Dockerfiles copient tout le repo (COPY . .) pour permettre au build Maven d'accéder au parent pom si c'est un projet
multi-modules Maven.

Compose injecte les variables SPRING_DATASOURCE_* & DISCORD_* à l'exécution.

Pour builder sans compose : docker build -f modules/gov/Dockerfile . -t gov:dev (idem pour world).

Optionnel : docker buildx bake avec docker-bake.hcl.

Bon déploiement !