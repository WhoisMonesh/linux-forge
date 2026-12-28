```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cron.conf
d /run/cron 0750 root root 1d
EOF
```
