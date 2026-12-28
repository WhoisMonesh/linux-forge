```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/cache.yaml
_format_version: "3.0"
services:
  - name: cache-svc
    url: http://127.0.0.1:8614
EOF
```
