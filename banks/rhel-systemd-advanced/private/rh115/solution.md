```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-ing.path
[Unit]
Description=Watch ing
[Path]
PathChanged=/opt/watch/ing
[Install]
WantedBy=multi-user.target
EOF
```
