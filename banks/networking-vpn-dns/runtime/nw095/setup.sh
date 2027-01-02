#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/horizon.corefile
# Production configuration (horizon.corefile | networking-vpn-dns/nw095)
legacy_accept_all_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw095)
EOF
