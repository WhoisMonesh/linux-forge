```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/fin.conf
[fin]
  path = /srv/smb/fin
  read only = no
  valid users = @fin
EOF
```
