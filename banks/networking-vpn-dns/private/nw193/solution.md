```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/carbon.conf
vrrp_instance VI_CARBON {
    state BACKUP
    interface eth0
    virtual_router_id 62
    virtual_ipaddress { 10.60.13.254 }
}
EOF
```
