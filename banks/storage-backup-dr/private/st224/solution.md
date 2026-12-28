```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/flag.conf
[flag]
  path = /srv/smb/flag
  read only = no
  valid users = @flag
EOF
```
