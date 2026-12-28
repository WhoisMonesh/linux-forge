#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/beta.conf
# Production configuration: beta.conf (keepalived-vrrp-ha-block-for | nw182)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_BETA {
    state BACKUP
    interface eth0
    virtual_router_id 51
    virtual_ipaddress { STALE_ADDR_NW182 }
}
# End of managed configuration (nw182)
EOF
