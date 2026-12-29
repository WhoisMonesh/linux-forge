#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-beacon.conf
# Production configuration: wg-beacon.conf (wireguard-vpn-tunnel-config- | nw131)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.11.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw131)
EOF
chmod 0644 /etc/wireguard/wg-beacon.conf
