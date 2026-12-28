```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-ha.path
[Unit]
Description=Watch ha
[Path]
PathChanged=/opt/watch/ha
[Install]
WantedBy=multi-user.target
EOF
```
