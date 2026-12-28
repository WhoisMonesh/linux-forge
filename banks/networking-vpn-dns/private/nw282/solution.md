```bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/lattice.nft
table inet lattice_filter {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
EOF
```
