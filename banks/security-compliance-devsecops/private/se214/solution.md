```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/db
# AppArmor profile for db
/usr/local/bin/db rix,
/var/log/db.log rw,
EOF
```
