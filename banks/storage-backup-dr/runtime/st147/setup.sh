#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/cms.exports
# Production configuration (cms.exports | storage-backup-dr/st147)
LEGACY_DRIFT_ST147 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st147)
EOF
