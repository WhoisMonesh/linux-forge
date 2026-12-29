#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-crown.conf
# Production configuration: wg-crown.conf (wireguard-vpn-tunnel-config- | nw140)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.20.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw140)
EOF
chmod 0644 /etc/wireguard/wg-crown.conf
