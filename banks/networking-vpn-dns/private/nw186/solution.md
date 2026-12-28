```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/zeta.conf
vrrp_instance VI_ZETA {
    state BACKUP
    interface eth0
    virtual_router_id 55
    virtual_ipaddress { 10.60.6.254 }
}
EOF
```
