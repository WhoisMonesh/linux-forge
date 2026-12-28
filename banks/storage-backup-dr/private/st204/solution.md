```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cdn.conf
[cdn]
  path = /srv/smb/cdn
  read only = no
  valid users = @cdn
EOF
```
