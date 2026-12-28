```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/ha.conf
[ha]
  path = /srv/smb/ha
  read only = no
  valid users = @ha
EOF
```
