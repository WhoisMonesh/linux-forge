```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/blob.yaml
_format_version: "3.0"
services:
  - name: blob-svc
    url: http://127.0.0.1:8611
EOF
```
