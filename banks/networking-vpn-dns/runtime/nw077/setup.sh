#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/cobalt.corefile
# Production configuration (cobalt.corefile | networking-vpn-dns/nw077)
legacy_accept_all_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw077)
EOF
