#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/lens.conf
# Production configuration: lens.conf (keepalived-vrrp-ha-block-for | nw224)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_LENS {
    state BACKUP
    interface eth0
    virtual_router_id 93
    virtual_ipaddress { STALE_ADDR_NW224 }
}
# End of managed configuration (nw224)
EOF
