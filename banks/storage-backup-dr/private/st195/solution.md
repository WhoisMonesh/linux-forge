```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/bak.conf
[bak]
  path = /srv/smb/bak
  read only = no
  valid users = @bak
EOF
```
