#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/form.conf
# Production configuration: form.conf (zfs-dataset-policy-form-zfs | st040)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST040
compression=lz4
atime=off
quota=50G
# End of managed configuration (st040)
EOF
