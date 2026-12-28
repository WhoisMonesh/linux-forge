```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cdn.path
[Unit]
Description=Watch cdn
[Path]
PathChanged=/opt/watch/cdn
[Install]
WantedBy=multi-user.target
EOF
```
