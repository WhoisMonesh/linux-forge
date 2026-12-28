```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/flow.yaml
_format_version: "3.0"
services:
  - name: flow-svc
    url: http://127.0.0.1:8638
EOF
```
