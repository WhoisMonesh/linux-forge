```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/cloud.conf
vrrp_instance VI_CLOUD {
    state BACKUP
    interface eth0
    virtual_router_id 65
    virtual_ipaddress { 10.60.16.254 }
}
EOF
```
