#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-core.conf
# Production configuration: wg-core.conf (wireguard-vpn-tunnel-config- | nw139)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.19.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw139)
EOF
chmod 0644 /etc/wireguard/wg-core.conf
