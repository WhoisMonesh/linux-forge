#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/bridge.conf
# Production configuration: bridge.conf (keepalived-vrrp-ha-block-for | nw192)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_BRIDGE {
    state BACKUP
    interface eth0
    virtual_router_id 61
    virtual_ipaddress { STALE_ADDR_NW192 }
}
# End of managed configuration (nw192)
EOF
