```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/helpdesk.yml
http:
  routers:
    helpdesk:
      rule: "Host(`helpdesk.internal`)"
      service: helpdesk-svc
  services:
    helpdesk-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8578"
EOF
```
