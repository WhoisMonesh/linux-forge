```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/docs.yaml
_format_version: "3.0"
services:
  - name: docs-svc
    url: http://127.0.0.1:8629
EOF
```
