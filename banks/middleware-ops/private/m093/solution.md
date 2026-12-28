```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/apt-report
0 3 * * 1 root /usr/local/bin/apt-report.sh
EOF
```
