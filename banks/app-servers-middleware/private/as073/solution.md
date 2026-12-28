```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/fraud.yml
http:
  routers:
    fraud:
      rule: "Host(`fraud.internal`)"
      service: fraud-svc
  services:
    fraud-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8573"
EOF
```
