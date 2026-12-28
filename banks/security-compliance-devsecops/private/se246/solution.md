```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/map
# AppArmor profile for map
/usr/local/bin/map rix,
/var/log/map.log rw,
EOF
```
