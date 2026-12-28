```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/idx.conf
[idx]
  path = /srv/smb/idx
  read only = no
  valid users = @idx
EOF
```
