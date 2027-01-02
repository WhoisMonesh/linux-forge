#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/meteor.corefile
# Production configuration (meteor.corefile | networking-vpn-dns/nw110)
legacy_accept_all_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw110)
EOF
