#!/usr/bin/env bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.crown.internal
; BIND9 authoritative DNS zone (db.crown.internal | nw020)
$TTL 300
$TTL 300
@ IN SOA ns1.crown.internal. admin.crown.internal. (2026122801 3600 600 86400 300)
@ IN A STALE_ADDR_NW020
www         IN CNAME @
ns1         IN A     10.50.0.2
monitor     IN A     10.50.0.40
@           IN TXT   "v=spf1 -all"
EOF
