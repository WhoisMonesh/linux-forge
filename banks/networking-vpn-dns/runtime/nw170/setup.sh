#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-meteor.conf
# Production configuration: wg-meteor.conf (wireguard-vpn-tunnel-config- | nw170)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.50.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw170)
EOF
chmod 0644 /etc/wireguard/wg-meteor.conf
