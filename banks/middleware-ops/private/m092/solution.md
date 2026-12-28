```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/sec-scan
0 2 * * 0 root /usr/local/bin/sec-scan.sh
EOF
```
