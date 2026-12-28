```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/api
# AppArmor profile for api
/usr/local/bin/api rix,
/var/log/api.log rw,
EOF
```
