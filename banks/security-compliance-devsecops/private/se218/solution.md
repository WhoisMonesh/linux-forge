```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/etl
# AppArmor profile for etl
/usr/local/bin/etl rix,
/var/log/etl.log rw,
EOF
```
