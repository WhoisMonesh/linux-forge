```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/docs.conf
[docs]
  path = /srv/smb/docs
  read only = no
  valid users = @docs
EOF
```
