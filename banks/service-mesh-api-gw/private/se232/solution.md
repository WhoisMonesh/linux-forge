```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/gw.yaml
_format_version: "3.0"
services:
  - name: gw-svc
    url: http://127.0.0.1:8645
EOF
```
