```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/nosniff.conf
X-Content-Type-Options nosniff
EOF
```
