```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cache.path
[Unit]
Description=Watch cache
[Path]
PathChanged=/opt/watch/cache
[Install]
WantedBy=multi-user.target
EOF
```
