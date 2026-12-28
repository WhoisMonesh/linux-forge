```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/crm.yaml
_format_version: "3.0"
services:
  - name: crm-svc
    url: http://127.0.0.1:8624
EOF
```
