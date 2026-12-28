```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/map.conf
[map]
  path = /srv/smb/map
  read only = no
  valid users = @map
EOF
```
