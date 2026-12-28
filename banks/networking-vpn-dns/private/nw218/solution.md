```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/jet.conf
vrrp_instance VI_JET {
    state BACKUP
    interface eth0
    virtual_router_id 87
    virtual_ipaddress { 10.60.38.254 }
}
EOF
```
