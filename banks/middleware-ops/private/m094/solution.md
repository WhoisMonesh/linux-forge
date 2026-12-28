```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/archive-logs
0 4 1 * * root /usr/local/bin/archive-logs.sh
EOF
```
