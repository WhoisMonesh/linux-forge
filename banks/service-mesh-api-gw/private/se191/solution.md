```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/app.yaml
_format_version: "3.0"
services:
  - name: app-svc
    url: http://127.0.0.1:8604
EOF
```
