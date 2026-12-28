```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/grpc.conf
[grpc]
  path = /srv/smb/grpc
  read only = no
  valid users = @grpc
EOF
```
