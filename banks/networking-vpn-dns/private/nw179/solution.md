```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-oxide.conf
[Interface]
Address = 10.80.59.1/24
ListenPort = 51878
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-oxide.conf
```
