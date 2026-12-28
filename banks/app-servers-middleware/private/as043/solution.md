```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/analytics.yml
http:
  routers:
    analytics:
      rule: "Host(`analytics.internal`)"
      service: analytics-svc
  services:
    analytics-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8543"
EOF
```
