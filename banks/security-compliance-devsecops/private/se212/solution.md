```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cron
# AppArmor profile for cron
/usr/local/bin/cron rix,
/var/log/cron.log rw,
EOF
```
