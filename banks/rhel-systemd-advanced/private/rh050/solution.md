```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-iam.socket
[Unit]
Description=Socket iam
[Socket]
ListenStream=9449
[Install]
WantedBy=sockets.target
EOF
```
