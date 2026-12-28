```bash
mkdir -p /etc/traefik/dynamic
cat <<'EOF' > /etc/traefik/dynamic/blog.yml
http:
  routers:
    blog:
      rule: "Host(`blog.internal`)"
      service: blog-svc
  services:
    blog-svc:
      loadBalancer:
        servers:
          - url: "http://127.0.0.1:8549"
EOF
```
