```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-granite.conf
[Interface]
Address = 10.80.32.1/24
ListenPort = 51851
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-granite.conf
```
