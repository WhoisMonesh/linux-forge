```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/boot.yaml
_format_version: "3.0"
services:
  - name: boot-svc
    url: http://127.0.0.1:8612
EOF
```
