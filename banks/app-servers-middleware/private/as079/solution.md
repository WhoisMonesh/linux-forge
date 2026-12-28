```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/hr.yml
http:
  routers:
    hr:
      rule: "Host(`hr.internal`)"
      service: hr-svc
  services:
    hr-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8579"
EOF
```
