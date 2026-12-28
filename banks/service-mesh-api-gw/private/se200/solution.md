```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/bus.yaml
_format_version: "3.0"
services:
  - name: bus-svc
    url: http://127.0.0.1:8613
EOF
```
