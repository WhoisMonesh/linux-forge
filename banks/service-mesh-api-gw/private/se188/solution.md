```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/adm.yaml
_format_version: "3.0"
services:
  - name: adm-svc
    url: http://127.0.0.1:8601
EOF
```
