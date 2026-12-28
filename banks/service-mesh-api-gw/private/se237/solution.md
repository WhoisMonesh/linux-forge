```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/idx.yaml
_format_version: "3.0"
services:
  - name: idx-svc
    url: http://127.0.0.1:8650
EOF
```
