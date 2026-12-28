```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/fw.conf
[fw]
  path = /srv/smb/fw
  read only = no
  valid users = @fw
EOF
```
