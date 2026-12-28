```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/bak
# AppArmor profile for bak
/usr/local/bin/bak rix,
/var/log/bak.log rw,
EOF
```
