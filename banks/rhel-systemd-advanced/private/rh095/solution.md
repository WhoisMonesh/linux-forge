```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-evt.path
[Unit]
Description=Watch evt
[Path]
PathChanged=/opt/watch/evt
[Install]
WantedBy=multi-user.target
EOF
```
