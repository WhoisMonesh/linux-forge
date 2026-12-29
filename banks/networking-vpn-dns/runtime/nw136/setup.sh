#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-cloud.conf
# Production configuration: wg-cloud.conf (wireguard-vpn-tunnel-config- | nw136)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.16.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw136)
EOF
chmod 0644 /etc/wireguard/wg-cloud.conf
