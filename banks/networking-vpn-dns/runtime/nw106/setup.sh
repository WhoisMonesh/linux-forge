#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/matrix.corefile
# Production configuration (matrix.corefile | networking-vpn-dns/nw106)
legacy_accept_all_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw106)
EOF
