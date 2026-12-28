```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-img.path
[Unit]
Description=Watch img
[Path]
PathChanged=/opt/watch/img
[Install]
WantedBy=multi-user.target
EOF
```
