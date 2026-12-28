```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/geo.conf
[geo]
  path = /srv/smb/geo
  read only = no
  valid users = @geo
EOF
```
