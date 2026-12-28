```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-beta.conf
[Interface]
Address = 10.80.2.1/24
ListenPort = 51821
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-beta.conf
```
