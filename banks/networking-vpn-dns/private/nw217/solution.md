```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/jade.conf
vrrp_instance VI_JADE {
    state BACKUP
    interface eth0
    virtual_router_id 86
    virtual_ipaddress { 10.60.37.254 }
}
EOF
```
