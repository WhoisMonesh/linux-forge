```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/fw.yaml
_format_version: "3.0"
services:
  - name: fw-svc
    url: http://127.0.0.1:8640
EOF
```
