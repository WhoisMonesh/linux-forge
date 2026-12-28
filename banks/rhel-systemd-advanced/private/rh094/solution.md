```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-etl.path
[Unit]
Description=Watch etl
[Path]
PathChanged=/opt/watch/etl
[Install]
WantedBy=multi-user.target
EOF
```
