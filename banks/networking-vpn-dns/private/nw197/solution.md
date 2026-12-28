```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/cobalt.conf
vrrp_instance VI_COBALT {
    state BACKUP
    interface eth0
    virtual_router_id 66
    virtual_ipaddress { 10.60.17.254 }
}
EOF
```
