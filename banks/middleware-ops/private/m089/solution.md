```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/cache-warm
*/30 * * * * root /usr/local/bin/cache-warm.sh
EOF
```
