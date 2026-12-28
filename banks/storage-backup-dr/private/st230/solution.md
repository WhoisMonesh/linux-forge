```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/gql.conf
[gql]
  path = /srv/smb/gql
  read only = no
  valid users = @gql
EOF
```
