```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-flag.path
[Unit]
Description=Watch flag
[Path]
PathChanged=/opt/watch/flag
[Install]
WantedBy=multi-user.target
EOF
```
