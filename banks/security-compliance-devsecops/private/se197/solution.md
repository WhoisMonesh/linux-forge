```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/bill
# AppArmor profile for bill
/usr/local/bin/bill rix,
/var/log/bill.log rw,
EOF
```
