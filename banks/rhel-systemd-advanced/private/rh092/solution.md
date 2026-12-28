```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-docs.path
[Unit]
Description=Watch docs
[Path]
PathChanged=/opt/watch/docs
[Install]
WantedBy=multi-user.target
EOF
```
