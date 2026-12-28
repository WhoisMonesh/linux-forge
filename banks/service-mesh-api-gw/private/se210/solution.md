```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/core.yaml
_format_version: "3.0"
services:
  - name: core-svc
    url: http://127.0.0.1:8623
EOF
```
