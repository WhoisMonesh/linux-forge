```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/img
# AppArmor profile for img
/usr/local/bin/img rix,
/var/log/img.log rw,
EOF
```
