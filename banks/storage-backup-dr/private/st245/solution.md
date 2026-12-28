```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/mail.conf
[mail]
  path = /srv/smb/mail
  read only = no
  valid users = @mail
EOF
```
