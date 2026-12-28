```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-batch.path
[Unit]
Description=Watch batch
[Path]
PathChanged=/opt/watch/batch
[Install]
WantedBy=multi-user.target
EOF
```
