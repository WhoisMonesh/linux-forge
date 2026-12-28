```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/core.conf
[core]
  path = /srv/smb/core
  read only = no
  valid users = @core
EOF
```
