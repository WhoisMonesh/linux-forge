#!/usr/bin/env bash
mkdir -p /etc/fstab.d
cat <<'EOF' > /etc/fstab.d/mount-04.conf
# Persistent mount configuration (mount-04.conf | i024)
# <file system>                         <mount point>  <type> <options>          <dump> <pass>
UUID=demo-0004 LEGACY_DRIFT_I024 xfs defaults,noatime 0 2
EOF
