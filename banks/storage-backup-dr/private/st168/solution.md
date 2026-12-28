```bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/gql.exports
/srv/nfs/gql 10.20.30.0/24(rw,sync,no_subtree_check)
EOF
```
