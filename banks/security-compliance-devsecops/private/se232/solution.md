```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/gw
# AppArmor profile for gw
/usr/local/bin/gw rix,
/var/log/gw.log rw,
EOF
```
