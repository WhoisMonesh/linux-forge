```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/email.yml
http:
  routers:
    email:
      rule: "Host(`email.internal`)"
      service: email-svc
  services:
    email-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8563"
EOF
```
