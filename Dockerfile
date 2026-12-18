# Stage 1: Build static site with Hugo
FROM hugomods/hugo:std-0.139.0 AS builder
WORKDIR /src
COPY . .
RUN hugo --minify

# Stage 2: Serve with Caddy (lightweight + automatic HTTPS)
FROM caddy:2-alpine
RUN apk upgrade --no-cache
COPY Caddyfile /etc/caddy/Caddyfile
COPY --from=builder /src/public /srv
EXPOSE 80 443
