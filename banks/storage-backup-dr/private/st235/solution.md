```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/hr.conf
[hr]
  path = /srv/smb/hr
  read only = no
  valid users = @hr
EOF
```
