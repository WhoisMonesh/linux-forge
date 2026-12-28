```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/chat.yaml
_format_version: "3.0"
services:
  - name: chat-svc
    url: http://127.0.0.1:8619
EOF
```
