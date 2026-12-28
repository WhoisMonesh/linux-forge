```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-atlas.conf
[Interface]
Address = 10.80.10.1/24
ListenPort = 51829
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-atlas.conf
```
