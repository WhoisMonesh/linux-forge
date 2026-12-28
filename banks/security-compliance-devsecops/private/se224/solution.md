```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/flag
# AppArmor profile for flag
/usr/local/bin/flag rix,
/var/log/flag.log rw,
EOF
```
