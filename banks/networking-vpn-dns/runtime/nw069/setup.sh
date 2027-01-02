#!/usr/bin/env bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/apex.corefile
# Production configuration (apex.corefile | networking-vpn-dns/nw069)
legacy_accept_all_rule {
    forward . 10.20.30.1
    cache 30
}
# End managed section (nw069)
EOF
