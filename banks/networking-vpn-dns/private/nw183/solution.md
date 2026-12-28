```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/gamma.conf
vrrp_instance VI_GAMMA {
    state BACKUP
    interface eth0
    virtual_router_id 52
    virtual_ipaddress { 10.60.3.254 }
}
EOF
```
