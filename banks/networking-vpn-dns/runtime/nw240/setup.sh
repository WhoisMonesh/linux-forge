#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/peak.conf
# Production configuration: peak.conf (keepalived-vrrp-ha-block-for | nw240)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_PEAK {
    state BACKUP
    interface eth0
    virtual_router_id 109
    virtual_ipaddress { STALE_ADDR_NW240 }
}
# End of managed configuration (nw240)
EOF
