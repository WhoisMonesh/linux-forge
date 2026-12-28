```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/graphql.yml
http:
  routers:
    graphql:
      rule: "Host(`graphql.internal`)"
      service: graphql-svc
  services:
    graphql-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8576"
EOF
```
