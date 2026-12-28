```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/chat.yml
http:
  routers:
    chat:
      rule: "Host(`chat.internal`)"
      service: chat-svc
  services:
    chat-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8554"
EOF
```
