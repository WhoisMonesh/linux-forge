```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/identity.yml
http:
  routers:
    identity:
      rule: "Host(`identity.internal`)"
      service: identity-svc
  services:
    identity-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8580"
EOF
```
