```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/adm
# AppArmor profile for adm
/usr/local/bin/adm rix,
/var/log/adm.log rw,
EOF
```
