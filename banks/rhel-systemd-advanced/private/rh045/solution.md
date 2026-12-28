```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-grpc.socket
[Unit]
Description=Socket grpc
[Socket]
ListenStream=9444
[Install]
WantedBy=sockets.target
EOF
```
