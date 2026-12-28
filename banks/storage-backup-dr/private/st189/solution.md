```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/alert.conf
[alert]
  path = /srv/smb/alert
  read only = no
  valid users = @alert
EOF
```
