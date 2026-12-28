#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/zeta.corefile
# Production configuration (zeta.corefile | networking-vpn-dns/nw066)
LEGACY_DRIFT_NW066 {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw066)
EOF
