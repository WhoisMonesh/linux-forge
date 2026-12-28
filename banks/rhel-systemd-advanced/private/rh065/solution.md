```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-alert.path
[Unit]
Description=Watch alert
[Path]
PathChanged=/opt/watch/alert
[Install]
WantedBy=multi-user.target
EOF
```
