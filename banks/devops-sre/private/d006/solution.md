```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/nginx-reload.sh
#!/usr/bin/env bash
nginx -t
EOF
chmod +x /usr/local/bin/nginx-reload.sh
```
