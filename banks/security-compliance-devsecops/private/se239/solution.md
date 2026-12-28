```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/ing
# AppArmor profile for ing
/usr/local/bin/ing rix,
/var/log/ing.log rw,
EOF
```
