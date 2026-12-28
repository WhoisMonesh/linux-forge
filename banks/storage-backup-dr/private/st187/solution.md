```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/acct.conf
[acct]
  path = /srv/smb/acct
  read only = no
  valid users = @acct
EOF
```
