```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/crm.yml
http:
  routers:
    crm:
      rule: "Host(`crm.internal`)"
      service: crm-svc
  services:
    crm-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8558"
EOF
```
