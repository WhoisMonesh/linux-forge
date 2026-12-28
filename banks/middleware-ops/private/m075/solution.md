```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/status.conf
stub_status on;
EOF
```
