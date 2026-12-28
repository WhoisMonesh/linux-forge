#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/nimbus.conf
# Production configuration: nimbus.conf (keepalived-vrrp-ha-block-for | nw232)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_NIMBUS {
    state BACKUP
    interface eth0
    virtual_router_id 101
    virtual_ipaddress { STALE_ADDR_NW232 }
}
# End of managed configuration (nw232)
EOF
