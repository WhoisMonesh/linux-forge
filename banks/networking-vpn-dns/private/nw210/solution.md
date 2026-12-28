```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/fusion.conf
vrrp_instance VI_FUSION {
    state BACKUP
    interface eth0
    virtual_router_id 79
    virtual_ipaddress { 10.60.30.254 }
}
EOF
```
