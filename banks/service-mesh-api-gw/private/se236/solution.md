```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/iam.yaml
_format_version: "3.0"
services:
  - name: iam-svc
    url: http://127.0.0.1:8649
EOF
```
