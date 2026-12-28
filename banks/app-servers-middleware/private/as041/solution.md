```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/accounts.yml
http:
  routers:
    accounts:
      rule: "Host(`accounts.internal`)"
      service: accounts-svc
  services:
    accounts-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8541"
EOF
```
