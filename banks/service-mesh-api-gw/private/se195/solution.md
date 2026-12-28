```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/bak.yaml
_format_version: "3.0"
services:
  - name: bak-svc
    url: http://127.0.0.1:8608
EOF
```
