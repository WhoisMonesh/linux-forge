```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/hook.conf
[hook]
  path = /srv/smb/hook
  read only = no
  valid users = @hook
EOF
```
