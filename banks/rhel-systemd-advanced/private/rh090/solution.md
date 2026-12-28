```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-db.path
[Unit]
Description=Watch db
[Path]
PathChanged=/opt/watch/db
[Install]
WantedBy=multi-user.target
EOF
```
