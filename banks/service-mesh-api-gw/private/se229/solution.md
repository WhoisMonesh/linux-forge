```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/git.yaml
_format_version: "3.0"
services:
  - name: git-svc
    url: http://127.0.0.1:8642
EOF
```
