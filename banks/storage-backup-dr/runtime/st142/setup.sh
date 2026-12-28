#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/cdn.exports
# Production configuration (cdn.exports | storage-backup-dr/st142)
LEGACY_DRIFT_ST142 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st142)
EOF
