```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/peak.conf
vrrp_instance VI_PEAK {
    state BACKUP
    interface eth0
    virtual_router_id 109
    virtual_ipaddress { 10.60.60.254 }
}
EOF
```
