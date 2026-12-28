```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/auth.yml
http:
  routers:
    auth:
      rule: "Host(`auth.internal`)"
      service: auth-svc
  services:
    auth-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8547"
EOF
```
