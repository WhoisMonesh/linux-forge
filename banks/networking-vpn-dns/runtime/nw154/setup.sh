#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-helix.conf
# Production configuration: wg-helix.conf (wireguard-vpn-tunnel-config- | nw154)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.34.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw154)
EOF
chmod 0644 /etc/wireguard/wg-helix.conf
