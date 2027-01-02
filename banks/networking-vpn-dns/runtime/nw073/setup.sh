#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/carbon.corefile
# Production configuration (carbon.corefile | networking-vpn-dns/nw073)
legacy_accept_all_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw073)
EOF
