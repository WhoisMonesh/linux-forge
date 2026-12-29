#!/usr/bin/env bash
mkdir -p /etc/nftables.d
cat <<'EOF' > /etc/nftables.d/comet.nft
# Security policy rules (comet.nft | nw258)
# Compliance baseline: CIS / SOC2
table inet old_filter {
    chain input {
        type filter hook input priority 0; policy drop;
        tcp dport 443 accept
    }
}
# End of ruleset (nw258)
EOF
