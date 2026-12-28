```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cdn
# AppArmor profile for cdn
/usr/local/bin/cdn rix,
/var/log/cdn.log rw,
EOF
```
