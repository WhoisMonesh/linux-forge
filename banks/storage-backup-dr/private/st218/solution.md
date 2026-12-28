```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/etl.conf
[etl]
  path = /srv/smb/etl
  read only = no
  valid users = @etl
EOF
```
