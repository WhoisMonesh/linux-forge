```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-fusion.conf
[Interface]
Address = 10.80.30.1/24
ListenPort = 51849
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-fusion.conf
```
