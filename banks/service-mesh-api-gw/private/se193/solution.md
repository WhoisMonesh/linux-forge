```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/auth.yaml
_format_version: "3.0"
services:
  - name: auth-svc
    url: http://127.0.0.1:8606
EOF
```
