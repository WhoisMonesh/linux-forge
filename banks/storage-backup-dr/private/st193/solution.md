```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/auth.conf
[auth]
  path = /srv/smb/auth
  read only = no
  valid users = @auth
EOF
```
