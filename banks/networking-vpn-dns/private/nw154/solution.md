```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-helix.conf
[Interface]
Address = 10.80.34.1/24
ListenPort = 51853
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-helix.conf
```
