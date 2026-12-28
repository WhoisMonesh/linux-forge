```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/db.conf
[db]
  path = /srv/smb/db
  read only = no
  valid users = @db
EOF
```
