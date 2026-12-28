#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/oxide.conf
# Production configuration: oxide.conf (keepalived-vrrp-ha-block-for | nw239)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_OXIDE {
    state BACKUP
    interface eth0
    virtual_router_id 108
    virtual_ipaddress { STALE_ADDR_NW239 }
}
# End of managed configuration (nw239)
EOF
