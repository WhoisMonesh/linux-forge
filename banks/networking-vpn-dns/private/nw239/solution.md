```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/oxide.conf
vrrp_instance VI_OXIDE {
    state BACKUP
    interface eth0
    virtual_router_id 108
    virtual_ipaddress { 10.60.59.254 }
}
EOF
```
