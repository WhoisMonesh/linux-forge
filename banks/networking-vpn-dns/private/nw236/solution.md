```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/onyx.conf
vrrp_instance VI_ONYX {
    state BACKUP
    interface eth0
    virtual_router_id 105
    virtual_ipaddress { 10.60.56.254 }
}
EOF
```
