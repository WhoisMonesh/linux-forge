```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/standup-digest
0 6 * * 1-5 root /usr/local/bin/standup-digest.sh
EOF
```
