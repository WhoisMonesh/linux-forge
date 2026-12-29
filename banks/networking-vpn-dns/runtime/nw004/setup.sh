#!/usr/bin/env bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.delta.internal
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
; BIND9 authoritative DNS zone (db.delta.internal | nw004)
$TTL 300
$TTL 300
@ IN SOA ns1.delta.internal. admin.delta.internal. (2026122801 3600 600 86400 300)
@ IN A STALE_ADDR_NW004
www         IN CNAME @
ns1         IN A     10.50.0.2
monitor     IN A     10.50.0.40
@           IN TXT   "v=spf1 -all"
EOF
