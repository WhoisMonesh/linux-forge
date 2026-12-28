```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/acct.yaml
_format_version: "3.0"
services:
  - name: acct-svc
    url: http://127.0.0.1:8600
EOF
```
