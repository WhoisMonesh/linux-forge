#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/lattice.corefile
# Production configuration (lattice.corefile | networking-vpn-dns/nw102)
LEGACY_DRIFT_NW102 {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw102)
EOF
