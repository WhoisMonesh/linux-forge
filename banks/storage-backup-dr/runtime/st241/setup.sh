#!/usr/bin/env bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/job.conf
# Production configuration: job.conf (samba-share-block-job-smb | st241)
# Track: storage-backup-dr | Environment: production
[job]
  old_backup_dataset
  read only = no
  valid users = @job
# End of managed configuration (st241)
EOF
