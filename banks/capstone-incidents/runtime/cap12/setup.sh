#!/usr/bin/env bash
mkdir -p /etc/bind/zones
cat <<'EOF' > /etc/bind/zones/db.corp.internal
; Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
$TTL 300
@   IN  SOA ns1.corp.internal. hostmaster.corp.internal. (
        2026123001 3600 600 86400 300 )
@   IN  NS  ns1.corp.internal.
api IN  A   192.0.2.99
EOF
cat <<'EOF' > /etc/bind/named.conf.options
options {
    directory "/var/cache/bind";
    recursion no;
    allow-query { 10.0.0.0/8; };
};
EOF
