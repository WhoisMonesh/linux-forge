```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/blob
# AppArmor profile for blob
/usr/local/bin/blob rix,
/var/log/blob.log rw,
EOF
```
