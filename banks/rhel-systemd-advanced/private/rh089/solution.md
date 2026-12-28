```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-data.path
[Unit]
Description=Watch data
[Path]
PathChanged=/opt/watch/data
[Install]
WantedBy=multi-user.target
EOF
```
