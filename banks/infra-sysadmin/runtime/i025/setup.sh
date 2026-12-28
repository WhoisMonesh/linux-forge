#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-05.conf
# Persistent mount configuration (mount-05.conf | i025)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-0005 LEGACY_DRIFT_I025 ext4 defaults,noatime 0 2
EOF
