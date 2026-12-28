```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-mercury.conf
[Interface]
Address = 10.80.48.1/24
ListenPort = 51867
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-mercury.conf
```
