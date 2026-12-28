```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cache.conf
[cache]
  path = /srv/smb/cache
  read only = no
  valid users = @cache
EOF
```
