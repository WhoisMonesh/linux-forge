```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-file.path
[Unit]
Description=Watch file
[Path]
PathChanged=/opt/watch/file
[Install]
WantedBy=multi-user.target
EOF
```
