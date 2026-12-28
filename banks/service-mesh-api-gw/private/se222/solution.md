```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/file.yaml
_format_version: "3.0"
services:
  - name: file-svc
    url: http://127.0.0.1:8635
EOF
```
