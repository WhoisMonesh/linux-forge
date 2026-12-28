```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-api.path
[Unit]
Description=Watch api
[Path]
PathChanged=/opt/watch/api
[Install]
WantedBy=multi-user.target
EOF
```
