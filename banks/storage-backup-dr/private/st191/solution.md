```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/app.conf
[app]
  path = /srv/smb/app
  read only = no
  valid users = @app
EOF
```
