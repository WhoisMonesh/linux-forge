```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/alert
# AppArmor profile for alert
/usr/local/bin/alert rix,
/var/log/alert.log rw,
EOF
```
