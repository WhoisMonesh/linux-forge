```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/sock-gql.socket
[Unit]
Description=Socket gql
[Socket]
ListenStream=9443
[Install]
WantedBy=sockets.target
EOF
```
