```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/log.conf
[log]
  path = /srv/smb/log
  read only = no
  valid users = @log
EOF
```
