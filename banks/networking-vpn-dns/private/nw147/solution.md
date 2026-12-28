```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-flare.conf
[Interface]
Address = 10.80.27.1/24
ListenPort = 51846
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-flare.conf
```
