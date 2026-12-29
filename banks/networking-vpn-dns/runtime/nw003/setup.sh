#!/usr/bin/env bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.gamma.internal
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
; BIND9 authoritative DNS zone (db.gamma.internal | nw003)
$TTL 300
$TTL 300
@ IN SOA ns1.gamma.internal. admin.gamma.internal. (2026122801 3600 600 86400 300)
@ IN A STALE_ADDR_NW003
www         IN CNAME @
ns1         IN A     10.50.0.2
monitor     IN A     10.50.0.40
@           IN TXT   "v=spf1 -all"
EOF
