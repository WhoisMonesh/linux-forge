```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cms.conf
[cms]
  path = /srv/smb/cms
  read only = no
  valid users = @cms
EOF
```
