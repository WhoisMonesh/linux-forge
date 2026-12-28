```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/bus
# AppArmor profile for bus
/usr/local/bin/bus rix,
/var/log/bus.log rw,
EOF
```
