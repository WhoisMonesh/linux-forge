```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/ing.conf
[ing]
  path = /srv/smb/ing
  read only = no
  valid users = @ing
EOF
```
