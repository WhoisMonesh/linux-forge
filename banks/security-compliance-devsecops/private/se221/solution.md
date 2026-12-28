```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/fed
# AppArmor profile for fed
/usr/local/bin/fed rix,
/var/log/fed.log rw,
EOF
```
