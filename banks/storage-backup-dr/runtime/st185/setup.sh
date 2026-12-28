#!/usr/bin/env bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/mesh.exports
# Production configuration (mesh.exports | storage-backup-dr/st185)
LEGACY_DRIFT_ST185 10.20.30.0/24(rw,sync,no_subtree_check)
# End managed section (st185)
EOF
