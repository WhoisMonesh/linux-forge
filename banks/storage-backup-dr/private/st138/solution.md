```bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/bus.exports
/srv/nfs/bus 10.20.30.0/24(rw,sync,no_subtree_check)
EOF
```
