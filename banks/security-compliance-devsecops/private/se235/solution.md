```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/hr
# AppArmor profile for hr
/usr/local/bin/hr rix,
/var/log/hr.log rw,
EOF
```
