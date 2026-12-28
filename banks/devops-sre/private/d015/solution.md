```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/cron-audit.sh
#!/usr/bin/env bash
crontab -l
EOF
chmod +x /usr/local/bin/cron-audit.sh
```
