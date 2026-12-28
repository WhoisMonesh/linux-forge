```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/db-dump
0 1 * * * root /usr/local/bin/db-dump.sh
EOF
```
