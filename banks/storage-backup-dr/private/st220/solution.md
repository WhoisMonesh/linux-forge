```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/exp.conf
[exp]
  path = /srv/smb/exp
  read only = no
  valid users = @exp
EOF
```
