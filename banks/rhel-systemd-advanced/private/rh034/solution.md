```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-exp.socket
[Unit]
Description=Socket exp
[Socket]
ListenStream=9433
[Install]
WantedBy=sockets.target
EOF
```
