```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/orbit.conf
vrrp_instance VI_ORBIT {
    state BACKUP
    interface eth0
    virtual_router_id 106
    virtual_ipaddress { 10.60.57.254 }
}
EOF
```
