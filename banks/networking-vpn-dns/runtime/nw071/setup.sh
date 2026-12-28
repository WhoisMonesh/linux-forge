#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/beacon.corefile
# Production configuration (beacon.corefile | networking-vpn-dns/nw071)
LEGACY_DRIFT_NW071 {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw071)
EOF
