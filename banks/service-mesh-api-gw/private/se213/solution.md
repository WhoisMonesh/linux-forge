```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/data.yaml
_format_version: "3.0"
services:
  - name: data-svc
    url: http://127.0.0.1:8626
EOF
```
