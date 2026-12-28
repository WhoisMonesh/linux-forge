```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/helix.conf
vrrp_instance VI_HELIX {
    state BACKUP
    interface eth0
    virtual_router_id 83
    virtual_ipaddress { 10.60.34.254 }
}
EOF
```
