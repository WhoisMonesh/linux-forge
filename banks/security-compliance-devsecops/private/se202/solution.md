```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/calc
# AppArmor profile for calc
/usr/local/bin/calc rix,
/var/log/calc.log rw,
EOF
```
