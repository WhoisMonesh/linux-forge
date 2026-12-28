```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-fin.path
[Unit]
Description=Watch fin
[Path]
PathChanged=/opt/watch/fin
[Install]
WantedBy=multi-user.target
EOF
```
