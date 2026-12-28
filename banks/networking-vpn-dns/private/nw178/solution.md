```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-origin.conf
[Interface]
Address = 10.80.58.1/24
ListenPort = 51877
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-origin.conf
```
