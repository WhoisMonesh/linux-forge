```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/batch.yaml
_format_version: "3.0"
services:
  - name: batch-svc
    url: http://127.0.0.1:8609
EOF
```
