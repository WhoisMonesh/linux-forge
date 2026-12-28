#!/usr/bin/env bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.lattice.internal
; BIND9 authoritative DNS zone (db.lattice.internal | nw042)
$TTL 300
$TTL 300
@ IN SOA ns1.lattice.internal. admin.lattice.internal. (2026122801 3600 600 86400 300)
@ IN A STALE_ADDR_NW042
www         IN CNAME @
ns1         IN A     10.50.0.2
monitor     IN A     10.50.0.40
@           IN TXT   "v=spf1 -all"
EOF
