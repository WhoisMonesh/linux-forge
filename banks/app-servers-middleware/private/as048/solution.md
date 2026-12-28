```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/billing.yml
http:
  routers:
    billing:
      rule: "Host(`billing.internal`)"
      service: billing-svc
  services:
    billing-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8548"
EOF
```
