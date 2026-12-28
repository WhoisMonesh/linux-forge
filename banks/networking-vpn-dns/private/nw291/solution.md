```bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/nexus.nft
table inet nexus_filter {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
EOF
```
