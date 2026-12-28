```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-bus.path
[Unit]
Description=Watch bus
[Path]
PathChanged=/opt/watch/bus
[Install]
WantedBy=multi-user.target
EOF
```
