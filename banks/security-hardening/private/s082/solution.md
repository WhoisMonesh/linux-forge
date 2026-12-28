```bash
mkdir -p /etc/audit/rules.d
cat <<'EOF' > /etc/audit/rules.d/cron.rules
-w /etc/crontab -p wa -k cron
EOF
```
