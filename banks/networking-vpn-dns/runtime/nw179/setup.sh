#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-oxide.conf
# Production configuration: wg-oxide.conf (wireguard-vpn-tunnel-config- | nw179)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.59.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw179)
EOF
chmod 0644 /etc/wireguard/wg-oxide.conf
