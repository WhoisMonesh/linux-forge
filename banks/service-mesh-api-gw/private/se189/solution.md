```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/alert.yaml
_format_version: "3.0"
services:
  - name: alert-svc
    url: http://127.0.0.1:8602
EOF
```
