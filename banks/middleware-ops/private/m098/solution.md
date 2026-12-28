```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/geoip-update
45 3 * * * root /usr/local/bin/geoip-update.sh
EOF
```
