```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/feed.yml
http:
  routers:
    feed:
      rule: "Host(`feed.internal`)"
      service: feed-svc
  services:
    feed-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8567"
EOF
```
