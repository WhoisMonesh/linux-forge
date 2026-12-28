```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-job.socket
[Unit]
Description=Socket job
[Socket]
ListenStream=9454
[Install]
WantedBy=sockets.target
EOF
```
