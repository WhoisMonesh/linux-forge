```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-theta.conf
[Interface]
Address = 10.80.7.1/24
ListenPort = 51826
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-theta.conf
```
