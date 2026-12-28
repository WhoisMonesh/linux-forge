```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/file.conf
[file]
  path = /srv/smb/file
  read only = no
  valid users = @file
EOF
```
