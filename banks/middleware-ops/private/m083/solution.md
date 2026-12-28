```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/nginx-rotate
0 3 * * * root /usr/local/bin/nginx-rotate.sh
EOF
```
