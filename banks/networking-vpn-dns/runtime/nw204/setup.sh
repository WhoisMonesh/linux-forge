#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/ember.conf
# Production configuration: ember.conf (keepalived-vrrp-ha-block-for | nw204)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_EMBER {
    state BACKUP
    interface eth0
    virtual_router_id 73
    virtual_ipaddress { STALE_ADDR_NW204 }
}
# End of managed configuration (nw204)
EOF
