```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/cli.conf
[cli]
  path = /srv/smb/cli
  read only = no
  valid users = @cli
EOF
```
