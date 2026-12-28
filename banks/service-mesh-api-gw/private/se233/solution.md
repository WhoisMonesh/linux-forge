```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/ha.yaml
_format_version: "3.0"
services:
  - name: ha-svc
    url: http://127.0.0.1:8646
EOF
```
