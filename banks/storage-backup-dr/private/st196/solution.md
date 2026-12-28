```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/batch.conf
[batch]
  path = /srv/smb/batch
  read only = no
  valid users = @batch
EOF
```
