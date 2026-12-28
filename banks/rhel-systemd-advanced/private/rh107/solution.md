```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-grpc.path
[Unit]
Description=Watch grpc
[Path]
PathChanged=/opt/watch/grpc
[Install]
WantedBy=multi-user.target
EOF
```
