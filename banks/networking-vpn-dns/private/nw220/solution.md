```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/kite.conf
vrrp_instance VI_KITE {
    state BACKUP
    interface eth0
    virtual_router_id 89
    virtual_ipaddress { 10.60.40.254 }
}
EOF
```
