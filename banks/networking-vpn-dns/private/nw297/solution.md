```bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/orbit.nft
table inet orbit_filter {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
EOF
```
