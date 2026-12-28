```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/fw
# AppArmor profile for fw
/usr/local/bin/fw rix,
/var/log/fw.log rw,
EOF
```
