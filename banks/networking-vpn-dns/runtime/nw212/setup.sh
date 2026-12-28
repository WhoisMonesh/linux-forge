#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/granite.conf
# Production configuration: granite.conf (keepalived-vrrp-ha-block-for | nw212)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_GRANITE {
    state BACKUP
    interface eth0
    virtual_router_id 81
    virtual_ipaddress { STALE_ADDR_NW212 }
}
# End of managed configuration (nw212)
EOF
