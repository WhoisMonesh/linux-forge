```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/booking.yml
http:
  routers:
    booking:
      rule: "Host(`booking.internal`)"
      service: booking-svc
  services:
    booking-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8550"
EOF
```
