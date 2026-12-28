```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-gw.path
[Unit]
Description=Watch gw
[Path]
PathChanged=/opt/watch/gw
[Install]
WantedBy=multi-user.target
EOF
```
