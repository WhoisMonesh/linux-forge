```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/batch
# AppArmor profile for batch
/usr/local/bin/batch rix,
/var/log/batch.log rw,
EOF
```
