```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/geo.yaml
_format_version: "3.0"
services:
  - name: geo-svc
    url: http://127.0.0.1:8641
EOF
```
