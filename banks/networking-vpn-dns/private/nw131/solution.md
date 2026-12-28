```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-beacon.conf
[Interface]
Address = 10.80.11.1/24
ListenPort = 51830
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-beacon.conf
```
