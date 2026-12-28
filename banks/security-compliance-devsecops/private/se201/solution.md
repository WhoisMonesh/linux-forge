```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/cache
# AppArmor profile for cache
/usr/local/bin/cache rix,
/var/log/cache.log rw,
EOF
```
