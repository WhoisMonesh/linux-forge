```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-edge.conf
[Interface]
Address = 10.80.23.1/24
ListenPort = 51842
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-edge.conf
```
