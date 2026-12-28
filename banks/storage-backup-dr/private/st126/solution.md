```bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/adm.exports
/srv/nfs/adm 10.20.30.0/24(rw,sync,no_subtree_check)
EOF
```
