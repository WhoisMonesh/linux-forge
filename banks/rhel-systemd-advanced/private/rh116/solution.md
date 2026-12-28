```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-inv.path
[Unit]
Description=Watch inv
[Path]
PathChanged=/opt/watch/inv
[Install]
WantedBy=multi-user.target
EOF
```
