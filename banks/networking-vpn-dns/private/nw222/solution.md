```bash
mkdir -p /etc/keepalived/conf.d
cat <<'EOF' > /etc/keepalived/conf.d/lattice.conf
vrrp_instance VI_LATTICE {
    state BACKUP
    interface eth0
    virtual_router_id 91
    virtual_ipaddress { 10.60.42.254 }
}
EOF
```
