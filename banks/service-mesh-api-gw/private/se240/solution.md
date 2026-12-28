```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/inv.yaml
_format_version: "3.0"
services:
  - name: inv-svc
    url: http://127.0.0.1:8653
EOF
```
