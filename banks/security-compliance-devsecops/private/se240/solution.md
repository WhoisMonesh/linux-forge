```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/inv
# AppArmor profile for inv
/usr/local/bin/inv rix,
/var/log/inv.log rw,
EOF
```
