```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/config.yml
http:
  routers:
    config:
      rule: "Host(`config.internal`)"
      service: config-svc
  services:
    config-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8557"
EOF
```
