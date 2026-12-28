```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/evt.conf
[evt]
  path = /srv/smb/evt
  read only = no
  valid users = @evt
EOF
```
