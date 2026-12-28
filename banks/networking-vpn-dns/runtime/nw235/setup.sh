#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/oasis.conf
# Production configuration: oasis.conf (keepalived-vrrp-ha-block-for | nw235)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_OASIS {
    state BACKUP
    interface eth0
    virtual_router_id 104
    virtual_ipaddress { STALE_ADDR_NW235 }
}
# End of managed configuration (nw235)
EOF
