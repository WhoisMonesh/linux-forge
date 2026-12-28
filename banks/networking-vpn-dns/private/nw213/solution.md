```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/harbor.conf
vrrp_instance VI_HARBOR {
    state BACKUP
    interface eth0
    virtual_router_id 82
    virtual_ipaddress { 10.60.33.254 }
}
EOF
```
