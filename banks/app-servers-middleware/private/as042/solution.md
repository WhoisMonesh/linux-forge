```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/admin.yml
http:
  routers:
    admin:
      rule: "Host(`admin.internal`)"
      service: admin-svc
  services:
    admin-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8542"
EOF
```
