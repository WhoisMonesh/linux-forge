```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/gateway.yml
http:
  routers:
    gateway:
      rule: "Host(`gateway.internal`)"
      service: gateway-svc
  services:
    gateway-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8574"
EOF
```
