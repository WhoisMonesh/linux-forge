```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/erp.yml
http:
  routers:
    erp:
      rule: "Host(`erp.internal`)"
      service: erp-svc
  services:
    erp-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8564"
EOF
```
