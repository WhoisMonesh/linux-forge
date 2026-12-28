```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/mail
# AppArmor profile for mail
/usr/local/bin/mail rix,
/var/log/mail.log rw,
EOF
```
