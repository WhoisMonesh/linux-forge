```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/beta.conf
vrrp_instance VI_BETA {
    state BACKUP
    interface eth0
    virtual_router_id 51
    virtual_ipaddress { 10.60.2.254 }
}
EOF
```
