```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/granite.conf
vrrp_instance VI_GRANITE {
    state BACKUP
    interface eth0
    virtual_router_id 81
    virtual_ipaddress { 10.60.32.254 }
}
EOF
```
