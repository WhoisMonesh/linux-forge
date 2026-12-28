#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-09.conf
# Persistent mount configuration (mount-09.conf | i029)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-0009 LEGACY_DRIFT_I029 ext4 defaults,noatime 0 2
EOF
