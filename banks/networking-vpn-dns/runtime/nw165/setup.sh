#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-lunar.conf
# Production configuration: wg-lunar.conf (wireguard-vpn-tunnel-config- | nw165)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.45.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw165)
EOF
chmod 0644 /etc/wireguard/wg-lunar.conf
