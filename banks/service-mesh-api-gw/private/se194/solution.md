```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/auto.yaml
_format_version: "3.0"
services:
  - name: auto-svc
    url: http://127.0.0.1:8607
EOF
```
