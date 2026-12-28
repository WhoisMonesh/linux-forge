```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/nimbus.conf
vrrp_instance VI_NIMBUS {
    state BACKUP
    interface eth0
    virtual_router_id 101
    virtual_ipaddress { 10.60.52.254 }
}
EOF
```
