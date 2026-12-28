```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/cdn.yml
http:
  routers:
    cdn:
      rule: "Host(`cdn.internal`)"
      service: cdn-svc
  services:
    cdn-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8553"
EOF
```
