```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-mail.path
[Unit]
Description=Watch mail
[Path]
PathChanged=/opt/watch/mail
[Install]
WantedBy=multi-user.target
EOF
```
