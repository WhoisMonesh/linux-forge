```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/metrics-flush
0 * * * * root /usr/local/bin/metrics-flush.sh
EOF
```
