```bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/lunar.nft
table inet lunar_filter {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
EOF
```
