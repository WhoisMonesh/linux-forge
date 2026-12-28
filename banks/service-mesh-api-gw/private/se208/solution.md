```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/cli.yaml
_format_version: "3.0"
services:
  - name: cli-svc
    url: http://127.0.0.1:8621
EOF
```
