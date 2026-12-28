```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/app
# AppArmor profile for app
/usr/local/bin/app rix,
/var/log/app.log rw,
EOF
```
