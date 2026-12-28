```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/disk-watch
*/10 * * * * root /usr/local/bin/disk-watch.sh
EOF
```
