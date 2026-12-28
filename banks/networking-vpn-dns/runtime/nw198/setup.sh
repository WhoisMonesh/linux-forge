#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/comet.conf
# Production configuration: comet.conf (keepalived-vrrp-ha-block-for | nw198)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_COMET {
    state BACKUP
    interface eth0
    virtual_router_id 67
    virtual_ipaddress { STALE_ADDR_NW198 }
}
# End of managed configuration (nw198)
EOF
