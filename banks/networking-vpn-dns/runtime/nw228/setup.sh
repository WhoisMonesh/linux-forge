#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/mercury.conf
# Production configuration: mercury.conf (keepalived-vrrp-ha-block-for | nw228)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_MERCURY {
    state BACKUP
    interface eth0
    virtual_router_id 97
    virtual_ipaddress { STALE_ADDR_NW228 }
}
# End of managed configuration (nw228)
EOF
