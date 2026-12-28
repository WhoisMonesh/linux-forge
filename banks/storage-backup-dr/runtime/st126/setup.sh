#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/adm.exports
# Production configuration (adm.exports | storage-backup-dr/st126)
LEGACY_DRIFT_ST126 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st126)
EOF
