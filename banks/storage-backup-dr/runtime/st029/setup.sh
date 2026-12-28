#!/usr/bin/env bash
mkdir -p /etc/zfs/conf.d
cat <<'EOF' > /etc/zfs/conf.d/dns.conf
# Production configuration: dns.conf (zfs-dataset-policy-dns-zfs | st029)
# Track: storage-backup-dr | Environment: production
dataset=LEGACY_DRIFT_ST029
compression=lz4
atime=off
quota=50G
# End of managed configuration (st029)
EOF
