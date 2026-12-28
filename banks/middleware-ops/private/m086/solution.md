```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/api-probe
*/5 * * * * root /usr/local/bin/api-probe.sh
EOF
```
