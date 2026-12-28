```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/cms.yaml
_format_version: "3.0"
services:
  - name: cms-svc
    url: http://127.0.0.1:8622
EOF
```
