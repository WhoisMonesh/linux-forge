```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/tmp-prune
0 0 * * 0 root /usr/local/bin/tmp-prune.sh
EOF
```
