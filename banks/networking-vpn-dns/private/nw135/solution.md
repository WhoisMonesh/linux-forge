```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-cipher.conf
[Interface]
Address = 10.80.15.1/24
ListenPort = 51834
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-cipher.conf
```
