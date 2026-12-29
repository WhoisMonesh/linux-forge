#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-epsilon.conf
# Production configuration: wg-epsilon.conf (wireguard-vpn-tunnel-config- | nw125)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.5.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw125)
EOF
chmod 0644 /etc/wireguard/wg-epsilon.conf
