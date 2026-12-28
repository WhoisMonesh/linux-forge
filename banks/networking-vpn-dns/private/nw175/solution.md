```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-oasis.conf
[Interface]
Address = 10.80.55.1/24
ListenPort = 51874
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-oasis.conf
```
