```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/lens.conf
vrrp_instance VI_LENS {
    state BACKUP
    interface eth0
    virtual_router_id 93
    virtual_ipaddress { 10.60.44.254 }
}
EOF
```
