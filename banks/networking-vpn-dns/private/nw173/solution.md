```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-node.conf
[Interface]
Address = 10.80.53.1/24
ListenPort = 51872
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-node.conf
```
