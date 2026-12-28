```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/kiosk.yaml
_format_version: "3.0"
services:
  - name: kiosk-svc
    url: http://127.0.0.1:8656
EOF
```
