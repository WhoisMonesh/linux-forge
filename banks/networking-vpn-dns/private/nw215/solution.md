```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/horizon.conf
vrrp_instance VI_HORIZON {
    state BACKUP
    interface eth0
    virtual_router_id 84
    virtual_ipaddress { 10.60.35.254 }
}
EOF
```
