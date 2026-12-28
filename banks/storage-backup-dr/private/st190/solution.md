```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/api.conf
[api]
  path = /srv/smb/api
  read only = no
  valid users = @api
EOF
```
