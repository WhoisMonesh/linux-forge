```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-boot.path
[Unit]
Description=Watch boot
[Path]
PathChanged=/opt/watch/boot
[Install]
WantedBy=multi-user.target
EOF
```
