```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cert
# AppArmor profile for cert
/usr/local/bin/cert rix,
/var/log/cert.log rw,
EOF
```
