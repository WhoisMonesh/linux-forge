```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-chat.path
[Unit]
Description=Watch chat
[Path]
PathChanged=/opt/watch/chat
[Install]
WantedBy=multi-user.target
EOF
```
