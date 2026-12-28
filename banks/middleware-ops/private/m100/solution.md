```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/staging-start
0 7 * * 1-5 root /usr/local/bin/staging-start.sh
EOF
```
