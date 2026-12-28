```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/audit.yml
http:
  routers:
    audit:
      rule: "Host(`audit.internal`)"
      service: audit-svc
  services:
    audit-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8546"
EOF
```
