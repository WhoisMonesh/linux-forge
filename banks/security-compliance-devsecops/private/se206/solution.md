```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/chat
# AppArmor profile for chat
/usr/local/bin/chat rix,
/var/log/chat.log rw,
EOF
```
