```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-falcon.conf
[Interface]
Address = 10.80.25.1/24
ListenPort = 51844
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-falcon.conf
```
