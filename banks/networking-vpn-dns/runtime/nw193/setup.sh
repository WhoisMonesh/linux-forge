#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/carbon.conf
# Production configuration: carbon.conf (keepalived-vrrp-ha-block-for | nw193)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_CARBON {
    state BACKUP
    interface eth0
    virtual_router_id 62
    virtual_ipaddress { STALE_ADDR_NW193 }
}
# End of managed configuration (nw193)
EOF
