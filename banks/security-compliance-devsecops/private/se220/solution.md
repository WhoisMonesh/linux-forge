```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/exp
# AppArmor profile for exp
/usr/local/bin/exp rix,
/var/log/exp.log rw,
EOF
```
