```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-form.socket
[Unit]
Description=Socket form
[Socket]
ListenStream=9439
[Install]
WantedBy=sockets.target
EOF
```
