#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/cert.exports
# Production configuration (cert.exports | storage-backup-dr/st143)
LEGACY_DRIFT_ST143 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st143)
EOF
