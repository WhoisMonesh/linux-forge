```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/finance.yml
http:
  routers:
    finance:
      rule: "Host(`finance.internal`)"
      service: finance-svc
  services:
    finance-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8569"
EOF
```
