```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-blob.path
[Unit]
Description=Watch blob
[Path]
PathChanged=/opt/watch/blob
[Install]
WantedBy=multi-user.target
EOF
```
