```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/file
# AppArmor profile for file
/usr/local/bin/file rix,
/var/log/file.log rw,
EOF
```
