```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-edge.path
[Unit]
Description=Watch edge
[Path]
PathChanged=/opt/watch/edge
[Install]
WantedBy=multi-user.target
EOF
```
