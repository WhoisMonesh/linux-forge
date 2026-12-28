```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/files.yml
http:
  routers:
    files:
      rule: "Host(`files.internal`)"
      service: files-svc
  services:
    files-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8568"
EOF
```
