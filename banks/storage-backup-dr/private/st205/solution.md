```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cert.conf
[cert]
  path = /srv/smb/cert
  read only = no
  valid users = @cert
EOF
```
