```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/evt
# AppArmor profile for evt
/usr/local/bin/evt rix,
/var/log/evt.log rw,
EOF
```
