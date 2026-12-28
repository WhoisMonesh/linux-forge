```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cron.conf
[cron]
  path = /srv/smb/cron
  read only = no
  valid users = @cron
EOF
```
