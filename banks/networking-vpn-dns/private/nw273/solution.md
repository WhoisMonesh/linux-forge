```bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/harbor.nft
table inet harbor_filter {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
EOF
```
