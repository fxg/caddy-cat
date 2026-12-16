# caddy-cat

Custom Caddy Docker image built with `xcaddy`, including DNS-01 challenge providers and additional modules.

## Included Modules

- **DNS Providers**
  - `github.com/caddy-dns/cloudflare` — Cloudflare DNS
  - `github.com/caddy-dns/alidns` — 阿里云 DNS (AliDNS)
  - `github.com/caddy-dns/tencentcloud` — 腾讯云 / DNSPod (`dnspod.cn`)
- **Other Modules**
  - `github.com/mholt/caddy-webdav` — WebDAV
  - `github.com/klzgrad/forwardproxy@naive` — Forward Proxy (NaiveProxy)

## Caddyfile DNS Examples

### Cloudflare

```caddyfile
example.com {
    tls {
        dns cloudflare {env.CLOUDFLARE_API_TOKEN}
    }
}
```

### 阿里云 (AliDNS)

```caddyfile
example.com {
    tls {
        dns alidns {
            access_key_id {env.ALIYUN_ACCESS_KEY_ID}
            access_key_secret {env.ALIYUN_ACCESS_KEY_SECRET}
        }
    }
}
```

### DNSPod (`dnspod.cn`) / 腾讯云 (Tencent Cloud)

```caddyfile
example.com {
    tls {
        dns tencentcloud {
            secret_id {env.TENCENTCLOUD_SECRET_ID}
            secret_key {env.TENCENTCLOUD_SECRET_KEY}
        }
    }
}
```

## GitHub Actions

Workflow `.github/workflows/deploy.yml` builds multi-arch images (`linux/amd64`, `linux/arm64/v8`) and pushes to DockerHub as `${DOCKERHUB_USERNAME}/caddy-cat:latest`.

Required repository secrets:
- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`
