```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/catalog.yml
http:
  routers:
    catalog:
      rule: "Host(`catalog.internal`)"
      service: catalog-svc
  services:
    catalog-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8552"
EOF
```
