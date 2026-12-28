#!/usr/bin/env bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/cipher.conf
# Production configuration: cipher.conf (keepalived-vrrp-ha-block-for | nw195)
# Track: networking-vpn-dns | Environment: production
vrrp_instance VI_CIPHER {
    state BACKUP
    interface eth0
    virtual_router_id 64
    virtual_ipaddress { STALE_ADDR_NW195 }
}
# End of managed configuration (nw195)
EOF
