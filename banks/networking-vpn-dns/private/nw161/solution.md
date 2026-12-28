```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-lantern.conf
[Interface]
Address = 10.80.41.1/24
ListenPort = 51860
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-lantern.conf
```
