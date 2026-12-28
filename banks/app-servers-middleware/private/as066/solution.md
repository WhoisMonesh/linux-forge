```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/export.yml
http:
  routers:
    export:
      rule: "Host(`export.internal`)"
      service: export-svc
  services:
    export-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8566"
EOF
```
