```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-fiber.conf
[Interface]
Address = 10.80.26.1/24
ListenPort = 51845
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-fiber.conf
```
