```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/downloads.yml
http:
  routers:
    downloads:
      rule: "Host(`downloads.internal`)"
      service: downloads-svc
  services:
    downloads-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8562"
EOF
```
