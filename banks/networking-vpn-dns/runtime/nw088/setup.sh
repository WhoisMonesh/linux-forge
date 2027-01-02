#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/forge.corefile
# Production configuration (forge.corefile | networking-vpn-dns/nw088)
legacy_accept_all_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw088)
EOF
