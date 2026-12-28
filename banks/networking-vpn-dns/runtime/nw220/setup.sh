#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/kite.conf
# Production configuration: kite.conf (keepalived-vrrp-ha-block-for | nw220)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_KITE {
    state BACKUP
    interface eth0
    virtual_router_id 89
    virtual_ipaddress { STALE_ADDR_NW220 }
}
# End of managed configuration (nw220)
EOF
