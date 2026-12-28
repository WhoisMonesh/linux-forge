```bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/beta.nft
table inet beta_filter {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
EOF
```
