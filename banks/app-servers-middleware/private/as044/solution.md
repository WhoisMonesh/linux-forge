```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/api.yml
http:
  routers:
    api:
      rule: "Host(`api.internal`)"
      service: api-svc
  services:
    api-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8544"
EOF
```
