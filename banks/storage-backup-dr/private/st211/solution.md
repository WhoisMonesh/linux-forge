```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/crm.conf
[crm]
  path = /srv/smb/crm
  read only = no
  valid users = @crm
EOF
```
