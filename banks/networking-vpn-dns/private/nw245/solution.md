```bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/epsilon.nft
table inet epsilon_filter {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
EOF
```
