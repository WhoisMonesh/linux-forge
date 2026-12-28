```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/data.yml
http:
  routers:
    data:
      rule: "Host(`data.internal`)"
      service: data-svc
  services:
    data-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8560"
EOF
```
