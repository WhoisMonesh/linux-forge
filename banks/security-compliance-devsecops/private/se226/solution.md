```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/form
# AppArmor profile for form
/usr/local/bin/form rix,
/var/log/form.log rw,
EOF
```
