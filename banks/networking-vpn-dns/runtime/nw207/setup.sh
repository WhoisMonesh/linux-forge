#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/flare.conf
# Production configuration: flare.conf (keepalived-vrrp-ha-block-for | nw207)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_FLARE {
    state BACKUP
    interface eth0
    virtual_router_id 76
    virtual_ipaddress { STALE_ADDR_NW207 }
}
# End of managed configuration (nw207)
EOF
