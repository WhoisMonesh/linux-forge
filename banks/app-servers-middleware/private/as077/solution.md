```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/grpc.yml
http:
  routers:
    grpc:
      rule: "Host(`grpc.internal`)"
      service: grpc-svc
  services:
    grpc-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8577"
EOF
```
