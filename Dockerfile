FROM caddy:builder AS builder

RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare@latest \
    --with github.com/caddy-dns/alidns@latest \
    --with github.com/caddy-dns/tencentcloud@latest \
    --with github.com/mholt/caddy-webdav \
    --with github.com/caddyserver/forwardproxy=github.com/klzgrad/forwardproxy@naive

FROM caddy:latest

COPY --from=builder /usr/bin/caddy /usr/bin/caddy


