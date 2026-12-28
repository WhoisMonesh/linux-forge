```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/dashboard.yml
http:
  routers:
    dashboard:
      rule: "Host(`dashboard.internal`)"
      service: dashboard-svc
  services:
    dashboard-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8559"
EOF
```
