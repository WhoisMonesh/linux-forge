```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/ci
# AppArmor profile for ci
/usr/local/bin/ci rix,
/var/log/ci.log rw,
EOF
```
