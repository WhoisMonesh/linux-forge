```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/meta.yaml
_format_version: "3.0"
services:
  - name: meta-svc
    url: http://127.0.0.1:8661
EOF
```
