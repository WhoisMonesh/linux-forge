```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cms
# AppArmor profile for cms
/usr/local/bin/cms rix,
/var/log/cms.log rw,
EOF
```
