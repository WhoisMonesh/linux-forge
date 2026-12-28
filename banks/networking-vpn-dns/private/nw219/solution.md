```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/kernel.conf
vrrp_instance VI_KERNEL {
    state BACKUP
    interface eth0
    virtual_router_id 88
    virtual_ipaddress { 10.60.39.254 }
}
EOF
```
