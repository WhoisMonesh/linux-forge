#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/legacy.conf
# Production configuration: legacy.conf (keepalived-vrrp-ha-block-for | nw223)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_LEGACY {
    state BACKUP
    interface eth0
    virtual_router_id 92
    virtual_ipaddress { STALE_ADDR_NW223 }
}
# End of managed configuration (nw223)
EOF
