#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/beacon.conf
# Production configuration: beacon.conf (keepalived-vrrp-ha-block-for | nw191)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_BEACON {
    state BACKUP
    interface eth0
    virtual_router_id 60
    virtual_ipaddress { STALE_ADDR_NW191 }
}
# End of managed configuration (nw191)
EOF
