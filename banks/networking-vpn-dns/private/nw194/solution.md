```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/cedar.conf
vrrp_instance VI_CEDAR {
    state BACKUP
    interface eth0
    virtual_router_id 63
    virtual_ipaddress { 10.60.14.254 }
}
EOF
```
