# Site: arquivos do frontend servidos pelo Caddy
FROM caddy:2-alpine
COPY Caddyfile /etc/caddy/Caddyfile
COPY codigo/frontend/ /srv/
