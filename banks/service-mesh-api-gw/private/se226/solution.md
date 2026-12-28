```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/form.yaml
_format_version: "3.0"
services:
  - name: form-svc
    url: http://127.0.0.1:8639
EOF
```
