#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/fix-nexus.conf
UUID=bad-nexus /mnt/nexus ext4 invalid_opt 0 0
EOF
