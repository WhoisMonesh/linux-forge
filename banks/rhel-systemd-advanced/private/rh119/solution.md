```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-kiosk.path
[Unit]
Description=Watch kiosk
[Path]
PathChanged=/opt/watch/kiosk
[Install]
WantedBy=multi-user.target
EOF
```
