```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-zeta.conf
[Interface]
Address = 10.80.6.1/24
ListenPort = 51825
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-zeta.conf
```
