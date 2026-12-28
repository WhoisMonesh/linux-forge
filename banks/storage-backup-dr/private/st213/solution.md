```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/data.conf
[data]
  path = /srv/smb/data
  read only = no
  valid users = @data
EOF
```
