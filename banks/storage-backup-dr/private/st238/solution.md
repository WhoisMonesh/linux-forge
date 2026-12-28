```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/img.conf
[img]
  path = /srv/smb/img
  read only = no
  valid users = @img
EOF
```
