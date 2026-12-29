#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/mesh.conf
# Production configuration: mesh.conf (samba-share-block-mesh-smb | st247)
# Track: storage-backup-dr | Environment: production
[mesh]
  old_backup_dataset
  read only = no
  valid users = @mesh
# End of managed configuration (st247)
EOF
