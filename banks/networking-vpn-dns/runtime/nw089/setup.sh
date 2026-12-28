#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/frost.corefile
# Production configuration (frost.corefile | networking-vpn-dns/nw089)
LEGACY_DRIFT_NW089 {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw089)
EOF
