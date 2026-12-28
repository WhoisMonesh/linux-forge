```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/adm.conf
[adm]
  path = /srv/smb/adm
  read only = no
  valid users = @adm
EOF
```
