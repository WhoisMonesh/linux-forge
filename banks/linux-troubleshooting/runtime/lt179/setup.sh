#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-job.conf
# Data mount for job
UUID=bad-job /mnt/job ext4 invalid_opt 0 0
EOF
