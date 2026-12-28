```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/ing.yaml
_format_version: "3.0"
services:
  - name: ing-svc
    url: http://127.0.0.1:8652
EOF
```
