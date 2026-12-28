```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/iam.conf
[iam]
  path = /srv/smb/iam
  read only = no
  valid users = @iam
EOF
```
