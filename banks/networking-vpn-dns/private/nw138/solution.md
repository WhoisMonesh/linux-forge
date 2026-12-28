```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-comet.conf
[Interface]
Address = 10.80.18.1/24
ListenPort = 51837
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-comet.conf
```
