```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-nimbus.conf
[Interface]
Address = 10.80.52.1/24
ListenPort = 51871
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-nimbus.conf
```
