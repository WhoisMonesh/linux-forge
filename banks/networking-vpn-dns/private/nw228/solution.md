```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/mercury.conf
vrrp_instance VI_MERCURY {
    state BACKUP
    interface eth0
    virtual_router_id 97
    virtual_ipaddress { 10.60.48.254 }
}
EOF
```
