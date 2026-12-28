```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/core
# AppArmor profile for core
/usr/local/bin/core rix,
/var/log/core.log rw,
EOF
```
