```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/log
# AppArmor profile for log
/usr/local/bin/log rix,
/var/log/log.log rw,
EOF
```
