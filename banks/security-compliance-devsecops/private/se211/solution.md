```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/crm
# AppArmor profile for crm
/usr/local/bin/crm rix,
/var/log/crm.log rw,
EOF
```
