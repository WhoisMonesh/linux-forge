```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-idx.path
[Unit]
Description=Watch idx
[Path]
PathChanged=/opt/watch/idx
[Install]
WantedBy=multi-user.target
EOF
```
