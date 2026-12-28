```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/fin.yaml
_format_version: "3.0"
services:
  - name: fin-svc
    url: http://127.0.0.1:8636
EOF
```
