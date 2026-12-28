#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/gamma.conf
# Production configuration: gamma.conf (keepalived-vrrp-ha-block-for | nw183)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_GAMMA {
    state BACKUP
    interface eth0
    virtual_router_id 52
    virtual_ipaddress { STALE_ADDR_NW183 }
}
# End of managed configuration (nw183)
EOF
