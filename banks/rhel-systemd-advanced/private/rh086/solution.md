```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-core.path
[Unit]
Description=Watch core
[Path]
PathChanged=/opt/watch/core
[Install]
WantedBy=multi-user.target
EOF
```
