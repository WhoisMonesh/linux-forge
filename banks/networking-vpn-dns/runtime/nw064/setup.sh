#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/delta.corefile
# Production configuration (delta.corefile | networking-vpn-dns/nw064)
legacy_accept_all_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw064)
EOF
