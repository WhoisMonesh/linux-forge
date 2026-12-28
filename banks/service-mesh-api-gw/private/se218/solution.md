```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/etl.yaml
_format_version: "3.0"
services:
  - name: etl-svc
    url: http://127.0.0.1:8631
EOF
```
