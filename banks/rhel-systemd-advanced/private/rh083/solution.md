```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-ci.path
[Unit]
Description=Watch ci
[Path]
PathChanged=/opt/watch/ci
[Install]
WantedBy=multi-user.target
EOF
```
