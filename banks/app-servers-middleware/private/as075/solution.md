```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/geo.yml
http:
  routers:
    geo:
      rule: "Host(`geo.internal`)"
      service: geo-svc
  services:
    geo-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8575"
EOF
```
