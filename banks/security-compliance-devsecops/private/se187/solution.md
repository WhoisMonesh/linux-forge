```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/acct
# AppArmor profile for acct
/usr/local/bin/acct rix,
/var/log/acct.log rw,
EOF
```
