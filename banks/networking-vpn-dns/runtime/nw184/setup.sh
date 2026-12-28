#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/delta.conf
# Production configuration: delta.conf (keepalived-vrrp-ha-block-for | nw184)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_DELTA {
    state BACKUP
    interface eth0
    virtual_router_id 53
    virtual_ipaddress { STALE_ADDR_NW184 }
}
# End of managed configuration (nw184)
EOF
