```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-fw.path
[Unit]
Description=Watch fw
[Path]
PathChanged=/opt/watch/fw
[Install]
WantedBy=multi-user.target
EOF
```
