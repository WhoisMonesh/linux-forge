#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/helix.conf
# Production configuration: helix.conf (keepalived-vrrp-ha-block-for | nw214)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_HELIX {
    state BACKUP
    interface eth0
    virtual_router_id 83
    virtual_ipaddress { STALE_ADDR_NW214 }
}
# End of managed configuration (nw214)
EOF
