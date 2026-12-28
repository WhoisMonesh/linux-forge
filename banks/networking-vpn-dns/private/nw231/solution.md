```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/nexus.conf
vrrp_instance VI_NEXUS {
    state BACKUP
    interface eth0
    virtual_router_id 100
    virtual_ipaddress { 10.60.51.254 }
}
EOF
```
