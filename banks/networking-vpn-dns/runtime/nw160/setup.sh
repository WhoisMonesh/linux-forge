#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-kite.conf
# Production configuration: wg-kite.conf (wireguard-vpn-tunnel-config- | nw160)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.40.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw160)
EOF
chmod 0644 /etc/wireguard/wg-kite.conf
