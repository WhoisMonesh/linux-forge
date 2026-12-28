```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/key.yaml
_format_version: "3.0"
services:
  - name: key-svc
    url: http://127.0.0.1:8655
EOF
```
