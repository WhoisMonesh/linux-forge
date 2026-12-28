```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/chat.conf
[chat]
  path = /srv/smb/chat
  read only = no
  valid users = @chat
EOF
```
