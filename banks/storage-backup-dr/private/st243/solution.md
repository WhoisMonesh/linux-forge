```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/kiosk.conf
[kiosk]
  path = /srv/smb/kiosk
  read only = no
  valid users = @kiosk
EOF
```
