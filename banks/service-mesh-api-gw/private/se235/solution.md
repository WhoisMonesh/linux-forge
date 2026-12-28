```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/hr.yaml
_format_version: "3.0"
services:
  - name: hr-svc
    url: http://127.0.0.1:8648
EOF
```
