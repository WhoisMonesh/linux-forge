```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/xframe.conf
X-Frame-Options DENY
EOF
```
