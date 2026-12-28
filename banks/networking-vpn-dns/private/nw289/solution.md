```bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/mesh.nft
table inet mesh_filter {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
EOF
```
