# Déploiement robuste (Oracle Cloud Always Free) — Tsumiyoku (gov + wiki + DB)

Ce pack installe sur **une VM gratuite Oracle** :

- **Caddy** (TLS auto, reverse proxy)
- **MariaDB 11.4** (DB unique, 2 bases : `tsumi_gov`, `tsumi_world`)
- **Deux apps Spring Boot** : `gov` (8080) et `world` (wiki, 8082)

## 0) Pré-requis côté Oracle Cloud

1. Crée un compte Oracle Cloud, va dans **Compute → Instances** → **Create Instance**.
2. Choisis l'image **Ubuntu 22.04** (ARM) et la forme **Ampere A1** (Always Free).
3. Ajoute ta **clé SSH publique**.
4. Dans **Virtual Cloud Network (VCN)**, ouvre le **Security List** pour **ingress TCP 80, 443** (CIDR 0.0.0.0/0).
5. Lance l'instance et note **l'adresse IP publique**.

## 1) DNS (chez Squarespace)

- `A @` → IP publique (pour `tsumiyoku.org`)
- `A gov` → IP publique (pour `gov.tsumiyoku.org`)
  Attends la propagation (5–30 min).

## 2) Préparer la VM

SSH vers la VM :

```bash
ssh ubuntu@IP_PUBLIQUE
```

## **Help with installation**

Install Docker + compose plugin

```bash
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER
newgrp docker
docker --version && docker compose version
```

**Swap (if needed, Maven compilation)**

```bash
sudo fallocate -l 2G /swapfile
sudo chmod 600 /swapfile
sudo mkswap /swapfile
sudo swapon /swapfile
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
```

**Deploy**
Depuis ta machine locale

```bash
scp -r tsumiyoku-deploy ubuntu@IP_PUBLIQUE:~/

cd ~/tsumiyoku-deploy
cp .env .env.local && nano .env.local
# -> remplace les mots de passe & secrets, puis:
export $(grep -v '^#' .env.local | xargs)  # charge dans l'env du shell actuel

```

**Launch**
```bash
docker compose up -d --build
docker compose logs -f caddy
# Attends que les certificats Let's Encrypt soient obtenus (quelques secondes/minutes)
docker compose logs -f gov
docker compose logs -f world
```

## Backup
```bash
sudo apt-get update && sudo apt-get install -y mariadb-client
chmod +x backup/backup.sh
./backup/backup.sh

crontab -e
0 3 * * * /home/ubuntu/tsumiyoku-deploy/backup/backup.sh >/home/ubuntu/backup.log 2>&1
```
Si tu modifies le code : `docker compose build --no-cache gov world && docker compose up -d`

Si tu changes seulement les confs : `docker compose up -d`

Logs : docker compose logs -f <service>