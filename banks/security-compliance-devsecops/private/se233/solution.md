```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/ha
# AppArmor profile for ha
/usr/local/bin/ha rix,
/var/log/ha.log rw,
EOF
```
