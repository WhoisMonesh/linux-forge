#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/dns.exports
# Production configuration (dns.exports | storage-backup-dr/st153)
LEGACY_DRIFT_ST153 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st153)
EOF
