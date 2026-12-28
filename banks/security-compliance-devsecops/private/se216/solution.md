```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/docs
# AppArmor profile for docs
/usr/local/bin/docs rix,
/var/log/docs.log rw,
EOF
```
