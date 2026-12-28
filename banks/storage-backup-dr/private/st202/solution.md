```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/calc.conf
[calc]
  path = /srv/smb/calc
  read only = no
  valid users = @calc
EOF
```
