```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/mail.yaml
_format_version: "3.0"
services:
  - name: mail-svc
    url: http://127.0.0.1:8658
EOF
```
