```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/docs.yml
http:
  routers:
    docs:
      rule: "Host(`docs.internal`)"
      service: docs-svc
  services:
    docs-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8561"
EOF
```
