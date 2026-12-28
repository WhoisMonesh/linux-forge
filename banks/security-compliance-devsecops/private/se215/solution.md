```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/dns
# AppArmor profile for dns
/usr/local/bin/dns rix,
/var/log/dns.log rw,
EOF
```
