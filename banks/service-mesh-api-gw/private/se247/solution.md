```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/mesh.yaml
_format_version: "3.0"
services:
  - name: mesh-svc
    url: http://127.0.0.1:8660
EOF
```
