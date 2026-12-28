```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/key
# AppArmor profile for key
/usr/local/bin/key rix,
/var/log/key.log rw,
EOF
```
