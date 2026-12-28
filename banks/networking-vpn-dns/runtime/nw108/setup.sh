#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/mercury.corefile
# Production configuration (mercury.corefile | networking-vpn-dns/nw108)
LEGACY_DRIFT_NW108 {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw108)
EOF
