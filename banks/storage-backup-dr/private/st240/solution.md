```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/inv.conf
[inv]
  path = /srv/smb/inv
  read only = no
  valid users = @inv
EOF
```
