#!/usr/bin/env bash
mkdir -p /etc/wireguard
cat <<'EOF' > /etc/wireguard/wg-lattice.conf
# Production configuration: wg-lattice.conf (wireguard-vpn-tunnel-config- | nw162)
# Track: networking-vpn-dns | Environment: production
[Interface]
Address = 10.80.42.1/24
legacy_accept_all_rule
PrivateKey = yAnz5Hc+gXXeD/4v4f7sM2k8pQrTuVwXyZ012345678=
# End of managed configuration (nw162)
EOF
chmod 0644 /etc/wireguard/wg-lattice.conf
