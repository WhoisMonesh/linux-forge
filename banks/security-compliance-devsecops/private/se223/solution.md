```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/fin
# AppArmor profile for fin
/usr/local/bin/fin rix,
/var/log/fin.log rw,
EOF
```
