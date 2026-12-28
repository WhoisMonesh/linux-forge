```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/log.yaml
_format_version: "3.0"
services:
  - name: log-svc
    url: http://127.0.0.1:8657
EOF
```
