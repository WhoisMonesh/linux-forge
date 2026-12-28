```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-auto.path
[Unit]
Description=Watch auto
[Path]
PathChanged=/opt/watch/auto
[Install]
WantedBy=multi-user.target
EOF
```
