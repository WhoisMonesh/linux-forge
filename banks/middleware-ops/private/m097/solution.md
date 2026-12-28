```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/audit-export
30 2 * * * root /usr/local/bin/audit-export.sh
EOF
```
