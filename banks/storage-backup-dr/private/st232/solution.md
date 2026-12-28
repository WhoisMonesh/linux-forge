```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/gw.conf
[gw]
  path = /srv/smb/gw
  read only = no
  valid users = @gw
EOF
```
