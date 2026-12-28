```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/bus.conf
[bus]
  path = /srv/smb/bus
  read only = no
  valid users = @bus
EOF
```
