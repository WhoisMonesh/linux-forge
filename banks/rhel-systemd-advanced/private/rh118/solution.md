```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-key.path
[Unit]
Description=Watch key
[Path]
PathChanged=/opt/watch/key
[Install]
WantedBy=multi-user.target
EOF
```
