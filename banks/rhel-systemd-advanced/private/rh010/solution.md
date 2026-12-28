```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-batch.socket
[Unit]
Description=Socket batch
[Socket]
ListenStream=9409
[Install]
WantedBy=sockets.target
EOF
```
