```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/cms.yml
http:
  routers:
    cms:
      rule: "Host(`cms.internal`)"
      service: cms-svc
  services:
    cms-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8556"
EOF
```
