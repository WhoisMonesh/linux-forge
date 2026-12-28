#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-03.conf
# Persistent mount configuration (mount-03.conf | i023)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-0003 LEGACY_DRIFT_I023 ext4 defaults,noatime 0 2
EOF
