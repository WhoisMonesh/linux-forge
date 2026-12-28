```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/git.conf
[git]
  path = /srv/smb/git
  read only = no
  valid users = @git
EOF
```
