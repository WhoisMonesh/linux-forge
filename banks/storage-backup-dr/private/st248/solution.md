```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/meta.conf
[meta]
  path = /srv/smb/meta
  read only = no
  valid users = @meta
EOF
```
