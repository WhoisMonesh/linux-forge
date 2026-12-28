```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/flags.yml
http:
  routers:
    flags:
      rule: "Host(`flags.internal`)"
      service: flags-svc
  services:
    flags-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8570"
EOF
```
