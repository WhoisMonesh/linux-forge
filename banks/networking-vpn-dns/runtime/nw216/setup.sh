#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/iron.conf
# Production configuration: iron.conf (keepalived-vrrp-ha-block-for | nw216)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_IRON {
    state BACKUP
    interface eth0
    virtual_router_id 85
    virtual_ipaddress { STALE_ADDR_NW216 }
}
# End of managed configuration (nw216)
EOF
