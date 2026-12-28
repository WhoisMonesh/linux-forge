```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-cedar.conf
[Interface]
Address = 10.80.14.1/24
ListenPort = 51833
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-cedar.conf
```
