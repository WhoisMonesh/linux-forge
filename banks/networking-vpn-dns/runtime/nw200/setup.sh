#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/crown.conf
# Production configuration: crown.conf (keepalived-vrrp-ha-block-for | nw200)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_CROWN {
    state BACKUP
    interface eth0
    virtual_router_id 69
    virtual_ipaddress { STALE_ADDR_NW200 }
}
# End of managed configuration (nw200)
EOF
