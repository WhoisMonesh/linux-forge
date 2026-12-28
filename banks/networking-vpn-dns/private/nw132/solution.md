```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-bridge.conf
[Interface]
Address = 10.80.12.1/24
ListenPort = 51831
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-bridge.conf
```
