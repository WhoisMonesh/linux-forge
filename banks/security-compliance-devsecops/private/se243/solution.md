```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/kiosk
# AppArmor profile for kiosk
/usr/local/bin/kiosk rix,
/var/log/kiosk.log rw,
EOF
```
