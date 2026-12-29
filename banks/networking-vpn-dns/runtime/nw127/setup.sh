#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-theta.conf
# Production configuration: wg-theta.conf (wireguard-vpn-tunnel-config- | nw127)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.7.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw127)
EOF
chmod 0644 /etc/wireguard/wg-theta.conf
