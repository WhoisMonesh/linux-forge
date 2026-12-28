```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/boot
# AppArmor profile for boot
/usr/local/bin/boot rix,
/var/log/boot.log rw,
EOF
```
