#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-01.conf
# Persistent mount configuration (mount-01.conf | i021)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-0001 LEGACY_DRIFT_I021 ext4 defaults,noatime 0 2
EOF
