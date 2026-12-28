#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-grpc.conf
# Data mount for grpc
UUID=bad-grpc /mnt/grpc ext4 invalid_opt 0 0
EOF
