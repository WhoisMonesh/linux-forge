```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-cli.path
[Unit]
Description=Watch cli
[Path]
PathChanged=/opt/watch/cli
[Install]
WantedBy=multi-user.target
EOF
```
