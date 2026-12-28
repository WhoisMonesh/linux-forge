```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/key.conf
[key]
  path = /srv/smb/key
  read only = no
  valid users = @key
EOF
```
