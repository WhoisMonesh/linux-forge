```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/arch.conf
[arch]
  path = /srv/smb/arch
  read only = no
  valid users = @arch
EOF
```
