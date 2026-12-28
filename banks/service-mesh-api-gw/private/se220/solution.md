```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/exp.yaml
_format_version: "3.0"
services:
  - name: exp-svc
    url: http://127.0.0.1:8633
EOF
```
