```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/s3-sync
0 5 * * * root /usr/local/bin/s3-sync.sh
EOF
```
