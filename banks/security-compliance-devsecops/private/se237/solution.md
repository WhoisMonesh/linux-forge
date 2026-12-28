```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/idx
# AppArmor profile for idx
/usr/local/bin/idx rix,
/var/log/idx.log rw,
EOF
```
