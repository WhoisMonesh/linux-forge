```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/auth
# AppArmor profile for auth
/usr/local/bin/auth rix,
/var/log/auth.log rw,
EOF
```
