```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-flow.path
[Unit]
Description=Watch flow
[Path]
PathChanged=/opt/watch/flow
[Install]
WantedBy=multi-user.target
EOF
```
