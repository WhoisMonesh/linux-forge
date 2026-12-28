```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-jet.conf
[Interface]
Address = 10.80.38.1/24
ListenPort = 51857
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-jet.conf
```
