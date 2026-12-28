```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/redis-bgsave
0 2 * * * root /usr/local/bin/redis-bgsave.sh
EOF
```
