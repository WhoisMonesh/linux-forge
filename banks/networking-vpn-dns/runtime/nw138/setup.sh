#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-comet.conf
# Production configuration: wg-comet.conf (wireguard-vpn-tunnel-config- | nw138)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.18.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw138)
EOF
chmod 0644 /etc/wireguard/wg-comet.conf
