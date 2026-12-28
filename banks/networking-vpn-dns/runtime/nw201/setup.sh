#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/drift.conf
# Production configuration: drift.conf (keepalived-vrrp-ha-block-for | nw201)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_DRIFT {
    state BACKUP
    interface eth0
    virtual_router_id 70
    virtual_ipaddress { STALE_ADDR_NW201 }
}
# End of managed configuration (nw201)
EOF
