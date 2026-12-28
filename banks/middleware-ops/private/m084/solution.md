```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/cert-check
0 4 * * * root /usr/local/bin/cert-check.sh
EOF
```
