#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-horizon.conf
# Production configuration: wg-horizon.conf (wireguard-vpn-tunnel-config- | nw155)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.35.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw155)
EOF
chmod 0644 /etc/wireguard/wg-horizon.conf
