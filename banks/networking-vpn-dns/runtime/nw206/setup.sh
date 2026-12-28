#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/fiber.conf
# Production configuration: fiber.conf (keepalived-vrrp-ha-block-for | nw206)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_FIBER {
    state BACKUP
    interface eth0
    virtual_router_id 75
    virtual_ipaddress { STALE_ADDR_NW206 }
}
# End of managed configuration (nw206)
EOF
