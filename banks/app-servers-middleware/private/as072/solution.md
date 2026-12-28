```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/forum.yml
http:
  routers:
    forum:
      rule: "Host(`forum.internal`)"
      service: forum-svc
  services:
    forum-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8572"
EOF
```
