```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/bill.yaml
_format_version: "3.0"
services:
  - name: bill-svc
    url: http://127.0.0.1:8610
EOF
```
