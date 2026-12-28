```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/auto
# AppArmor profile for auto
/usr/local/bin/auto rix,
/var/log/auto.log rw,
EOF
```
