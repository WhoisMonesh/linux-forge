```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/meta
# AppArmor profile for meta
/usr/local/bin/meta rix,
/var/log/meta.log rw,
EOF
```
