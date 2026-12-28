```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-mesh.socket
[Unit]
Description=Socket mesh
[Socket]
ListenStream=9460
[Install]
WantedBy=sockets.target
EOF
```
