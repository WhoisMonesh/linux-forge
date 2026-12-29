#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-omega.conf
# Production configuration: wg-omega.conf (wireguard-vpn-tunnel-config- | nw128)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.8.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw128)
EOF
chmod 0644 /etc/wireguard/wg-omega.conf
