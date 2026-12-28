#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/cedar.conf
# Production configuration: cedar.conf (keepalived-vrrp-ha-block-for | nw194)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_CEDAR {
    state BACKUP
    interface eth0
    virtual_router_id 63
    virtual_ipaddress { STALE_ADDR_NW194 }
}
# End of managed configuration (nw194)
EOF
