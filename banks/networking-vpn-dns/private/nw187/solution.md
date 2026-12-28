```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/theta.conf
vrrp_instance VI_THETA {
    state BACKUP
    interface eth0
    virtual_router_id 56
    virtual_ipaddress { 10.60.7.254 }
}
EOF
```
