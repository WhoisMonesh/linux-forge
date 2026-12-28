#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/meteor.conf
# Production configuration: meteor.conf (keepalived-vrrp-ha-block-for | nw230)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_METEOR {
    state BACKUP
    interface eth0
    virtual_router_id 99
    virtual_ipaddress { STALE_ADDR_NW230 }
}
# End of managed configuration (nw230)
EOF
