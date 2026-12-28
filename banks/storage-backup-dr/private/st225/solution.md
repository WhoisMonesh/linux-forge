```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/flow.conf
[flow]
  path = /srv/smb/flow
  read only = no
  valid users = @flow
EOF
```
