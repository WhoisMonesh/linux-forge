```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-log.path
[Unit]
Description=Watch log
[Path]
PathChanged=/opt/watch/log
[Install]
WantedBy=multi-user.target
EOF
```
