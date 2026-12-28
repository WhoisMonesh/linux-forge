```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/edge.yaml
_format_version: "3.0"
services:
  - name: edge-svc
    url: http://127.0.0.1:8630
EOF
```
