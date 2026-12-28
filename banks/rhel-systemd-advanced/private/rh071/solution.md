```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-bak.path
[Unit]
Description=Watch bak
[Path]
PathChanged=/opt/watch/bak
[Install]
WantedBy=multi-user.target
EOF
```
