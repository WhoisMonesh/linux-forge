```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-meta.path
[Unit]
Description=Watch meta
[Path]
PathChanged=/opt/watch/meta
[Install]
WantedBy=multi-user.target
EOF
```
