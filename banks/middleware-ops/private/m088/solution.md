```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/queue-depth
*/15 * * * * root /usr/local/bin/queue-depth.sh
EOF
```
