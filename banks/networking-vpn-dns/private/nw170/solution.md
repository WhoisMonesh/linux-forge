```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-meteor.conf
[Interface]
Address = 10.80.50.1/24
ListenPort = 51869
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-meteor.conf
```
