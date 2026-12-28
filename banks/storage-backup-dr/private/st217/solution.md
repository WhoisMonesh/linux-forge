```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/edge.conf
[edge]
  path = /srv/smb/edge
  read only = no
  valid users = @edge
EOF
```
