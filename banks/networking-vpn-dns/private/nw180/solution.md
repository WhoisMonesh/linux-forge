```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-peak.conf
[Interface]
Address = 10.80.60.1/24
ListenPort = 51879
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-peak.conf
```
