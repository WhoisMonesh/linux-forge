```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/auto.conf
[auto]
  path = /srv/smb/auto
  read only = no
  valid users = @auto
EOF
```
