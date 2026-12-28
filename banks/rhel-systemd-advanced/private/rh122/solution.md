```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-map.path
[Unit]
Description=Watch map
[Path]
PathChanged=/opt/watch/map
[Install]
WantedBy=multi-user.target
EOF
```
