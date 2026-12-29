#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-granite.conf
# Production configuration: wg-granite.conf (wireguard-vpn-tunnel-config- | nw152)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.32.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw152)
EOF
chmod 0644 /etc/wireguard/wg-granite.conf
