```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/cert.yaml
_format_version: "3.0"
services:
  - name: cert-svc
    url: http://127.0.0.1:8618
EOF
```
