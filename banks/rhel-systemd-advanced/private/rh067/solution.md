```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-app.path
[Unit]
Description=Watch app
[Path]
PathChanged=/opt/watch/app
[Install]
WantedBy=multi-user.target
EOF
```
