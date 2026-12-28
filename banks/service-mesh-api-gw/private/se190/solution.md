```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/api.yaml
_format_version: "3.0"
services:
  - name: api-svc
    url: http://127.0.0.1:8603
EOF
```
