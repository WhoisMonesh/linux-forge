#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-fiber.conf
# Production configuration: wg-fiber.conf (wireguard-vpn-tunnel-config- | nw146)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.26.1/24
deprecated_net_rule
PrivateKey = SIMULATED_WG_KEY
# End of managed configuration (nw146)
EOF
chmod 0644 /etc/wireguard/wg-fiber.conf
