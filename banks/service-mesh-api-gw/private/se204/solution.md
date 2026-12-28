```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/cdn.yaml
_format_version: "3.0"
services:
  - name: cdn-svc
    url: http://127.0.0.1:8617
EOF
```
