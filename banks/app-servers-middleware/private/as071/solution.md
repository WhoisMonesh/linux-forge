```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/forms.yml
http:
  routers:
    forms:
      rule: "Host(`forms.internal`)"
      service: forms-svc
  services:
    forms-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8571"
EOF
```
