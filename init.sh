git clone https://github.com/Miyokutsu/gov.tsumiyoku.org.git apps/gov
git clone https://github.com/Miyokutsu/tsumiyoku.org.git apps/wiki

cp .env .env.local && nano .env.local

docker compose up -d --build
docker compose logs -f caddy

docker compose logs -f gov
docker compose logs -f world