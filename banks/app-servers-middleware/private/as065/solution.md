```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/events.yml
http:
  routers:
    events:
      rule: "Host(`events.internal`)"
      service: events-svc
  services:
    events-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8565"
EOF
```
