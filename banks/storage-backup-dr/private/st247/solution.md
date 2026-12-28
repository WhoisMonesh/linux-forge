```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/mesh.conf
[mesh]
  path = /srv/smb/mesh
  read only = no
  valid users = @mesh
EOF
```
