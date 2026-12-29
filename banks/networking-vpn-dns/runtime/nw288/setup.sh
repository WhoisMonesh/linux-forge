#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/mercury.nft
# Security policy rules (mercury.nft | nw288)
# Compliance baseline: CIS / SOC2
table inet old_filter {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw288)
EOF
