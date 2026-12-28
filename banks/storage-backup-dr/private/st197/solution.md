```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/bill.conf
[bill]
  path = /srv/smb/bill
  read only = no
  valid users = @bill
EOF
```
