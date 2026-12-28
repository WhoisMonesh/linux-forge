```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/staging-stop
0 22 * * * root /usr/local/bin/staging-stop.sh
EOF
```
