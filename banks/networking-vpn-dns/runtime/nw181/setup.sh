#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/alpha.conf
# Production configuration: alpha.conf (keepalived-vrrp-ha-block-for | nw181)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_ALPHA {
    state BACKUP
    interface eth0
    virtual_router_id 50
    virtual_ipaddress { STALE_ADDR_NW181 }
}
# End of managed configuration (nw181)
EOF
