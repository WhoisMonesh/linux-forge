```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/bridge.conf
vrrp_instance VI_BRIDGE {
    state BACKUP
    interface eth0
    virtual_router_id 61
    virtual_ipaddress { 10.60.12.254 }
}
EOF
```
