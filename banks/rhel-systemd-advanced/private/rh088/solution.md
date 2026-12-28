```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cron.path
[Unit]
Description=Watch cron
[Path]
PathChanged=/opt/watch/cron
[Install]
WantedBy=multi-user.target
EOF
```
