```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/ci.conf
[ci]
  path = /srv/smb/ci
  read only = no
  valid users = @ci
EOF
```
