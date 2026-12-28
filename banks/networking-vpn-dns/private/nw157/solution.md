```bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-jade.conf
[Interface]
Address = 10.80.37.1/24
ListenPort = 51856
PrivateKey = SIMULATED_WG_KEY
EOF
chmod 0600 /etc/wireguard/wg-jade.conf
```
