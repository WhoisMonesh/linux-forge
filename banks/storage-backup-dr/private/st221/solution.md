```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/fed.conf
[fed]
  path = /srv/smb/fed
  read only = no
  valid users = @fed
EOF
```
