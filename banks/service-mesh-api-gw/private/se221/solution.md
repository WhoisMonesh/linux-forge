```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/fed.yaml
_format_version: "3.0"
services:
  - name: fed-svc
    url: http://127.0.0.1:8634
EOF
```
