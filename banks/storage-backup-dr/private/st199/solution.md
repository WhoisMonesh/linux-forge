```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/boot.conf
[boot]
  path = /srv/smb/boot
  read only = no
  valid users = @boot
EOF
```
