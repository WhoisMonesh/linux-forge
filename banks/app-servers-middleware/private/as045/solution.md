```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/assets.yml
http:
  routers:
    assets:
      rule: "Host(`assets.internal`)"
      service: assets-svc
  services:
    assets-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8545"
EOF
```
