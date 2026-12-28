```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/dns.conf
[dns]
  path = /srv/smb/dns
  read only = no
  valid users = @dns
EOF
```
