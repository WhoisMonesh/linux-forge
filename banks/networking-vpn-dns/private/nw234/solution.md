```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/nova.conf
vrrp_instance VI_NOVA {
    state BACKUP
    interface eth0
    virtual_router_id 103
    virtual_ipaddress { 10.60.54.254 }
}
EOF
```
