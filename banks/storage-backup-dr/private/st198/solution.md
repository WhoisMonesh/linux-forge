```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/blob.conf
[blob]
  path = /srv/smb/blob
  read only = no
  valid users = @blob
EOF
```
