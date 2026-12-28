```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/data
# AppArmor profile for data
/usr/local/bin/data rix,
/var/log/data.log rw,
EOF
```
