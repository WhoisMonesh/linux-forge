```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/map.yaml
_format_version: "3.0"
services:
  - name: map-svc
    url: http://127.0.0.1:8659
EOF
```
