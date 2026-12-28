#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/jet.conf
# Production configuration: jet.conf (keepalived-vrrp-ha-block-for | nw218)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_JET {
    state BACKUP
    interface eth0
    virtual_router_id 87
    virtual_ipaddress { STALE_ADDR_NW218 }
}
# End of managed configuration (nw218)
EOF
