```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/geo
# AppArmor profile for geo
/usr/local/bin/geo rix,
/var/log/geo.log rw,
EOF
```
