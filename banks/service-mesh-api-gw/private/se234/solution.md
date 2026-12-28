```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/hook.yaml
_format_version: "3.0"
services:
  - name: hook-svc
    url: http://127.0.0.1:8647
EOF
```
